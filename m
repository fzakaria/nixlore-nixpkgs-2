From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: allow version override
Date: Mon, 30 Jan 2023 16:46:45 +0000
Message-ID: <211149.rc1090882784@nixpkgs.nixlore.dev>
In-Reply-To: <211149.patch.39341af6b0e7@nixpkgs.nixlore.dev>
References: <211149@nixpkgs.nixlore.dev> <211149.patch.39341af6b0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211149#discussion_r1090882784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,12 +1,13 @@
> [...]
>    jar = fetchurl {
>      url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
>      sha256 = "sha256-NAl4+mCkO6xQQpIx2pd9tYX2N8VQa+2dmFwyBNbDa10=";
>    };
> -in stdenv.mkDerivation {
> +
>    pname = "papermc";
>    version = "${mcVersion}r${buildNum}";

pname and version should be moved up.
