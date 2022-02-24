From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Thu, 24 Feb 2022 20:28:28 +0000
Message-ID: <161111.rc814243747@nixpkgs.nixlore.dev>
In-Reply-To: <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev> <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#discussion_r814243747
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -29,7 +29,8 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
>  * `releaseRev` (optional, defaults to `(v: v)`), provides a default mapping from release names to revision hashes/branch names/tags,
>  * `displayVersion` (optional), provides a way to alter the computation of `name` from `pname`, by explaining how to display version numbers,
>  * `namePrefix` (optional, defaults to `[ "coq" ]`), provides a way to alter the computation of `name` from `pname`, by explaining which dependencies must occur in `name`,
> -* `extraBuildInputs` (optional), by default `buildInputs` just contains `coq`, this allows to add more build inputs,
> +* `extraNativeBuildInputs` (optional), by default `nativeBuildInputs` just contains `coq`, this allows to add more native build inputs, nativeBuildInputs are executalbes and buildInputs are libraries and dependencies,

```suggestion
* `extraNativeBuildInputs` (optional), by default `nativeBuildInputs` just contains `coq`, this allows to add more native build inputs, `nativeBuildInputs` are executables and `buildInputs` are libraries and dependencies,
```
