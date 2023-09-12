From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Tue, 12 Sep 2023 17:42:15 +0000
Message-ID: <253203.rc1323369631@nixpkgs.nixlore.dev>
In-Reply-To: <253203.r1622809316@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.r1622809316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1323369631
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +buildDotnetModule rec {
> +  pname = "AM2RLauncher";
> +  version = "2.3.0";
> +  src = fetchFromGitHub {
> +    owner = "AM2R-Community-Developers";
> +    repo = pname;
> +    rev = "c04bad8a331a4126d93e17020d090a2c7ee63c72";

That commit is out of tree, use this one instead.
5d8b7d9b3de68e6215c10b9fd223b7f1d5e40dea

(Also, change the sha256 accordingly. BTW, the current one isn't even correct)
