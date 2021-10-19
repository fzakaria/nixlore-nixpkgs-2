From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrw: 2018-10-26 -> 2021-10-14
Date: Tue, 19 Oct 2021 04:08:17 +0000
Message-ID: <141997.rc731477246@nixpkgs.nixlore.dev>
In-Reply-To: <141997.patch.722cdb0bab03@nixpkgs.nixlore.dev>
References: <141997@nixpkgs.nixlore.dev> <141997.patch.722cdb0bab03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141997#discussion_r731477246
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrw/default.nix b/pkgs/games/openrw/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  version = "2019-10-26";
> +  version = "2021-10-14";
>    pname = "openrw";
>  
>    src = fetchgit {
>      url = "https://github.com/rwengine/openrw";

```suggestion
  src = fetchFromGitHub {
    owner = "rwengine";
    repo = "openrw";
```
