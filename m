From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Wed, 27 Jan 2021 08:45:49 +0000
Message-ID: <110900.rc565123662@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r565123662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, python3Packages
> +, makeWrapper
> +, pcre
> +, sqlite
> +, python3
> +, rlwrap
> +}:
> +python3Packages.buildPythonApplication rec {

```suggestion
}:

python3Packages.buildPythonApplication rec {
```
