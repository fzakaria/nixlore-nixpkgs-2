From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-wayland: init at 1.7.2+wayland1
Date: Sun, 19 Dec 2021 02:39:30 +0000
Message-ID: <150169.rc771888435@nixpkgs.nixlore.dev>
In-Reply-To: <150169.rc770577610@nixpkgs.nixlore.dev>
References: <150169@nixpkgs.nixlore.dev> <150169.rc770577610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150169#discussion_r771888435
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wayland.nix b/pkgs/applications/misc/rofi/wayland.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "lbonn";
> +    repo = "rofi";
> +    rev = version;
> +    fetchSubmodules = true;
> +    sha256 = "8CLBBRvtz9nYAHJLdBUX99sH3ZC+242wUtE7tXm5B7o=";
> +  };
> +
> +  buildInputs = oldAttrs.buildInputs ++ [ wayland wayland-protocols ];

Thanks, updated!

And rebased on master, since #150165 was merged, now the PR only includes the commit for `rofi-wayland`
