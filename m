From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Thu, 28 Dec 2023 04:43:19 +0000
Message-ID: <220465.rc1437372573@nixpkgs.nixlore.dev>
In-Reply-To: <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1437372573
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.9.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "FriedrichFroebel";
> +    repo = "python-djvulibre";
> +    rev = "${version}";
> +    sha256 = "sha256-OrOZFvzDEBwBmIc+i3LjNTh6K2vhe6NWtSJrFTSkrgA=";

```suggestion
    hash = "sha256-OrOZFvzDEBwBmIc+i3LjNTh6K2vhe6NWtSJrFTSkrgA=";
```
