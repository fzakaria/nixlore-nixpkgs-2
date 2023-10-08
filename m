From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 21:42:38 +0000
Message-ID: <259784.rc1349781572@nixpkgs.nixlore.dev>
In-Reply-To: <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.patch.965f09efa46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349781572
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "spice-autorandr";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "seife";
> +    repo = name;
> +    rev = "0f61dc9";

use the full rev
