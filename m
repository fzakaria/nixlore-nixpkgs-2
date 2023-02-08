From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Wed, 08 Feb 2023 01:12:42 +0000
Message-ID: <213403.rc1099514723@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1099514723
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,65 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +
> +Dependencies needed only to run tests are similarly classified between native (executed during build) and non-native (executed at runtime):
> +- `nativeCheckInputs` for test tools needed on `$PATH` (like `ctest`) and [setup hooks](#ssec-setup-hooks) (for example [`pytestCheckHook`](#python))
> +- `checkInputs` for libraries linked into test executables (for example the `qcheck` OCaml package)
> +
> +These dependencies are only injected when `doCheck` is set to `true`.
> +
> +Consider for example this simplified derivation for `solo5`, a sandboxing tool:

```suggestion
#### Example

Consider this simplified derivation for `solo5`, a sandboxing tool:
```

Since the example is huge and the text before is quite long, it's worth having a subsection we can link to.
