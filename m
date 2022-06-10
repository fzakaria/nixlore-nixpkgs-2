From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.myst-parser: init at 0.18.0
Date: Fri, 10 Jun 2022 08:40:00 +0000
Message-ID: <177029.rc894295495@nixpkgs.nixlore.dev>
In-Reply-To: <177029.patch.eafcfbf6e5af@nixpkgs.nixlore.dev>
References: <177029@nixpkgs.nixlore.dev> <177029.patch.eafcfbf6e5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177029#discussion_r894295495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pytest/default.nix b/pkgs/development/python-modules/sphinx-pytest/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "sphinx-pytest";
> +  version = "0.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "chrisjsewell";
> +    repo = pname;
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
