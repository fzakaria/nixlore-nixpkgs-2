From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaysettings: init at 2022-05-25
Date: Sun, 29 May 2022 12:09:33 +0000
Message-ID: <175218.rc884260498@nixpkgs.nixlore.dev>
In-Reply-To: <175218.rc884200709@nixpkgs.nixlore.dev>
References: <175218@nixpkgs.nixlore.dev> <175218.rc884200709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175218#discussion_r884260498
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    ninja
> +    pkg-config
> +    python3
> +    vala
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [

Good. I fixed that.
