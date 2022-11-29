From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Tue, 29 Nov 2022 15:47:31 +0000
Message-ID: <193920.rc1034931151@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc1013501506@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc1013501506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1034931151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  icon = fetchurl {
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/craft_table.png?h=hmcl-bin";
> +    sha256 = "sha256-KYmhtTAbjHua/a5Wlsak5SRq+i1PHz09rVwZLwNqm0w";
> +  };
> +
> +  buildInputs = [ glib ];
> +  nativeBuildInputs = [ jdk wrapGAppsHook makeWrapper file copyDesktopItems ];

Then that was to much. I was just guessing.
