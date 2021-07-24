From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: mark packages as broken until 2.6.2 compatible release is made
Date: Sat, 24 Jul 2021 10:40:14 +0000
Message-ID: <131245.rc675982613@nixpkgs.nixlore.dev>
In-Reply-To: <131245.patch.2f12b0832ede@nixpkgs.nixlore.dev>
References: <131245@nixpkgs.nixlore.dev> <131245.patch.2f12b0832ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131245#discussion_r675982613
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -23,6 +23,8 @@ mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    # Remove if a version compatible with agda 2.6.2 is made
> +    broken = true;

`cubical` has been fixed and the fix has been merged into `haskell-updates`.

```suggestion
```
