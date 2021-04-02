From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: add setuptools_scm dependency
Date: Fri, 02 Apr 2021 15:42:48 +0000
Message-ID: <118332.rc606293827@nixpkgs.nixlore.dev>
In-Reply-To: <118332.patch.092d9d805b2f@nixpkgs.nixlore.dev>
References: <118332@nixpkgs.nixlore.dev> <118332.patch.092d9d805b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118332#discussion_r606293827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -9,6 +9,11 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "062nv4xkfsjc11k9m52dh6xjn9z68a4a6x1s8z05wwv4jbp1lkhn";
>    };
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools_scm

```suggestion
    python3.pkgs.setuptools-scm
```
