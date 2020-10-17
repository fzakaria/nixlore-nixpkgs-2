From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python{2,3}Package.apprise: fix missing dependencies
Date: Sat, 17 Oct 2020 18:28:33 +0000
Message-ID: <100446.rc506970508@nixpkgs.nixlore.dev>
In-Reply-To: <100446.patch.af876357768d@nixpkgs.nixlore.dev>
References: <100446@nixpkgs.nixlore.dev> <100446.patch.af876357768d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100446#discussion_r506970508
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gntp/default.nix b/pkgs/development/python-modules/gntp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gntp";
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1q6scs8lp84v0aph6b5c9jhv51rhq2vmzpdd38db92ybkq0g597l";
> +  };

this should be it's own commit:
```
python3Packages.gntp: init at 1.0.3
```
