From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.toolz: 0.10.0 -> 0.11.1
Date: Thu, 29 Oct 2020 16:03:17 +0000
Message-ID: <101363.rc514377951@nixpkgs.nixlore.dev>
In-Reply-To: <101363.patch.6a66e1b9fd26@nixpkgs.nixlore.dev>
References: <101363@nixpkgs.nixlore.dev> <101363.patch.6a66e1b9fd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101363#discussion_r514377951
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toolz/default.nix b/pkgs/development/python-modules/toolz/default.nix
> @@ -6,18 +6,16 @@
>  
>  buildPythonPackage rec {
>    pname = "toolz";
> -  version = "0.10.0";
> +  version = "0.11.1";

```suggestion
  version = "0.11.1";
  disabled = isPy27;
```
```
  Processing ./toolz-0.11.1-py2-none-any.whl
  ERROR: Package 'toolz' requires a different Python: 2.7.18 not in '>=3.5'
cannot build derivation '/nix/store/fja1cmxfc94wxcszlfpjh5i45rsizafn-python2.7-strategies-0.2.3.drv': 1 dependencies couldn't be built
```
