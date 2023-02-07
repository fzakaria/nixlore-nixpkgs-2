From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: clarify default check target
Date: Tue, 07 Feb 2023 11:12:37 +0000
Message-ID: <212642.rc1098520046@nixpkgs.nixlore.dev>
In-Reply-To: <212642.patch.edb26159dba8@nixpkgs.nixlore.dev>
References: <212642@nixpkgs.nixlore.dev> <212642.patch.edb26159dba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212642#discussion_r1098520046
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -626,7 +626,7 @@ Before and after running `make`, the hooks `preBuild` and `postBuild` are called
>  
>  ### The check phase {#ssec-check-phase}
>  
> -The check phase checks whether the package was built correctly by running its test suite. The default `checkPhase` calls `make check`, but only if the `doCheck` variable is enabled.
> +The check phase checks whether the package was built correctly by running its test suite. The default `checkPhase` calls `make $checkTarget`, but only if the `doCheck` variable is enabled (see below).

```suggestion
The check phase checks whether the package was built correctly by running its test suite. The default `checkPhase` calls `make $checkTarget`, but only if the [`doCheck` variable](#var-stdenv-doCheck) is enabled.
```

Since below or above may change and are not necessarily valid concepts in web documents to begin with, please just use a link.
