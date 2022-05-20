From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytesseract: 0.3.9 -> 0.3.10, enable tests
Date: Fri, 20 May 2022 21:24:13 +0000
Message-ID: <173752.rc878553570@nixpkgs.nixlore.dev>
In-Reply-To: <173752.patch.3b9965c34abf@nixpkgs.nixlore.dev>
References: <173752@nixpkgs.nixlore.dev> <173752.patch.3b9965c34abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173752#discussion_r878553570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytesseract/default.nix b/pkgs/development/python-modules/pytesseract/default.nix
> @@ -1,13 +1,17 @@
> [...]
>    format = "pyproject";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-fiuvx/SNG7cUQ85GM6VvXiGSWpjyIKNsM2KX7c0ZVtA=";
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "madmaze";

```suggestion
    owner = "madmaze";
    repo = pname;
```
otherwise muscle memory will fail when trying to visit github.com page.
