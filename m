From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-flask: remove support for python 2.7
Date: Wed, 14 Oct 2020 21:52:32 +0000
Message-ID: <100525.rc504995970@nixpkgs.nixlore.dev>
In-Reply-To: <100525.patch.3a6a04bda86b@nixpkgs.nixlore.dev>
References: <100525@nixpkgs.nixlore.dev> <100525.patch.3a6a04bda86b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100525#discussion_r504995970
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -12,14 +12,16 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    buildInputs = [

I know it's not your change, but may as well while we are addressing this
```suggestion
  checkInputs = [
```
