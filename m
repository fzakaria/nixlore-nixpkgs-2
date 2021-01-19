From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Tue, 19 Jan 2021 15:37:12 +0000
Message-ID: <95797.rc560269853@nixpkgs.nixlore.dev>
In-Reply-To: <95797.rc559763149@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.rc559763149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r560269853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "-I${SDL_image}/include/SDL"
> +    "-I${SDL_ttf}/include/SDL"
> +    "-I${gtk2.dev}/include/gtk-2.0"
> +    "-I${glib.dev}/include/glib-2.0"
> +  ];
> +
> +  # Also build the hvl2wav tool
> +  postBuild = "make -C hvl2wav";

Commands are usually written like this to make it easier to add or remove them. Also it makes sure there is a final new line so that the command gets executed correct.
