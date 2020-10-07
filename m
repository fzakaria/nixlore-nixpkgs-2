From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Wed, 07 Oct 2020 14:46:44 +0000
Message-ID: <99956.rc501073312@nixpkgs.nixlore.dev>
In-Reply-To: <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev> <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#discussion_r501073312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22990,7 +22990,10 @@ in
>      pkgs_ = pkgs.extend(_: prev: {
>        pythonInterpreters = prev.pythonInterpreters.override(oldAttrs: {
>          pkgs = oldAttrs.pkgs.extend(_: _: {
> -          inherit (pkgs) qt5 libsForQt514;
> +          # Use 5.14

```suggestion
          # Use 5.14 (https://github.com/qutebrowser/qutebrowser/issues/5359)
```
