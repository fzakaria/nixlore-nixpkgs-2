From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: add setuptools_scm dependency
Date: Fri, 02 Apr 2021 16:22:29 +0000
Message-ID: <118334.rc606310102@nixpkgs.nixlore.dev>
In-Reply-To: <118334.patch.757a09c4377f@nixpkgs.nixlore.dev>
References: <118334@nixpkgs.nixlore.dev> <118334.patch.757a09c4377f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118334#discussion_r606310102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -37,10 +37,13 @@ pythonPackages.buildPythonApplication rec {
> [...]
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
>    nativeBuildInputs = [
>      makeWrapper
>      gettext
>      pythonPackages.wrapPython
> +    pythonPackages.setuptools_scm

```suggestion
    pythonPackages.setuptools-scm
```
