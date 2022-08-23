From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 21:55:02 +0000
Message-ID: <188032.rc953141093@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r953141093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -734,6 +734,51 @@ work in any of the formats supported by `buildPythonPackage` currently,
> [...]
> +```
> +
> +The hook will automatically build and install the artifact into the
> +`doc` output, if it exists. It also provides an automatic diversion
> +for the artifacts of the `man` builder into the `man` target.
> +
> +```
> +  outputs = [

```suggestion
```nix
  outputs = [
    "out"
```
