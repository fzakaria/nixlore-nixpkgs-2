From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Wed, 07 Dec 2022 15:41:34 +0000
Message-ID: <204626.rc1042369270@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1040268810@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1040268810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1042369270
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -670,3 +670,18 @@ stdenv.mkDerivation {
> [...]
> +### Import From Derivation {#ssec-import-from-derivation}
> +
> +Import From Derivation (IFD) is disallowed in Nixpkgs for performance reasons:
> +[Hydra] evaluates the entire package set, and sequential builds during evalation would increase evaluation times to become impractical.
> +
> +[Hydra]: https://github.com/NixOS/hydra
> +
> +Import From Derivation can be worked around in some cases by checking light-weight intermediate build results, such as files containing dependency information, into version control and using them like regular sources.

Right. I was just stumbling over just saying "commit", because that's jargon and [appears to be non-grammatical](https://dictionary.cambridge.org/dictionary/english/commit) without a target.

```suggestion
Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
```
