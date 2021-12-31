From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.objax: init at 1.4.0
Date: Fri, 31 Dec 2021 19:53:30 +0000
Message-ID: <152973.rc777050348@nixpkgs.nixlore.dev>
In-Reply-To: <152973.patch.d293e098ab69@nixpkgs.nixlore.dev>
References: <152973@nixpkgs.nixlore.dev> <152973.patch.d293e098ab69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152973#discussion_r777050348
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "objax";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "objax";

```suggestion
    repo = pname;
```
nit
