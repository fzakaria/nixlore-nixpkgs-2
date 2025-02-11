From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Tue, 11 Feb 2025 21:43:46 +0000
Message-ID: <247799.rc1951651705@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1950894285@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1950894285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1951651705
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "readexe";
> +    rev = "v${version}";
> +    hash = "sha256-CT1EZQ3t7+5onmcUz5yGxDI24dyelUwYZFcL8YWZgPw=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {

i'm inclined to leave it as-is, which i find more readable and doesn't have the `version` footgun described in that comment
especially since the treewide change you linked also links to an open opposing PR,
keeping it conventional and solvable by whatever treewide solution ends up being implemented seems preferable
