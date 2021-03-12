From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfmt: init at 1.2.0
Date: Fri, 12 Mar 2021 23:48:54 +0000
Message-ID: <116102.rc593511186@nixpkgs.nixlore.dev>
In-Reply-To: <116102.patch.a30c3a31e4d3@nixpkgs.nixlore.dev>
References: <116102@nixpkgs.nixlore.dev> <116102.patch.a30c3a31e4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116102#discussion_r593511186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dfmt/default.nix b/pkgs/tools/text/dfmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +let
> +  inherit (python3.pkgs)
> +    buildPythonApplication
> +    fetchPypi
> +    pythonOlder;
> +in

```suggestion
with python3.pkgs;
```
