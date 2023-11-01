From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: 0.8.2 -> 0.9.1
Date: Wed, 01 Nov 2023 06:29:44 +0000
Message-ID: <257545.rc1378437659@nixpkgs.nixlore.dev>
In-Reply-To: <257545.patch.562376398d41@nixpkgs.nixlore.dev>
References: <257545@nixpkgs.nixlore.dev> <257545.patch.562376398d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257545#discussion_r1378437659
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
> @@ -1,27 +1,30 @@
> [...]
> +  version = "0.9";
>  
>    src = fetchFromGitLab {
>      owner = "Enthymeme";
>      repo = "hackneyed-x11-cursors";
>      rev = version;
> -    sha256 = "sha256-Wtrw/EzxCj4cAyfdBp0OJE4+c6FouW7+b6nFTLxdXNY=";
> +    hash = "sha256-HKX3r5vsrMnzKhV3MkjeRUB93W64orH2BZTtXX6FLTQ=";

```
error: hash mismatch in fixed-output derivation '/nix/store/7dl055fdccghlf8wp1dnj9qqkvwasmjx-source.drv':
         specified: sha256-HKX3r5vsrMnzKhV3MkjeRUB93W64orH2BZTtXX6FLTQ=
            got:    sha256-zkkR5CywZaMWLd8w2a/E5A6RNXK+PAQYM6y55tpjOaY=

```
