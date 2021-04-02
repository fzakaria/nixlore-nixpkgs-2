From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount_docverif: add build dependency
Date: Fri, 02 Apr 2021 16:26:19 +0000
Message-ID: <118301.rc606311551@nixpkgs.nixlore.dev>
In-Reply-To: <118301.patch.3c1e706beecf@nixpkgs.nixlore.dev>
References: <118301@nixpkgs.nixlore.dev> <118301.patch.3c1e706beecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118301#discussion_r606311551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount_docverif/default.nix b/pkgs/development/python-modules/beancount_docverif/default.nix
> @@ -14,6 +15,10 @@ buildPythonPackage rec {
>      sha256 = "1kjc0axrxpvm828lqq5m2ikq0ls8xksbmm7312zw867gdx56x5aj";
>    };
>  
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
