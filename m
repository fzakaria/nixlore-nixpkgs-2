From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Mon, 17 Jul 2023 20:45:21 +0000
Message-ID: <244044.rc1265885990@nixpkgs.nixlore.dev>
In-Reply-To: <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1265885990
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +- [`minver.nix`](minver.nix): A string of the minimum version of Nix that is required to evaluate Nixpkgs.
> +- [`tests`](tests): Tests, see [Running tests](#running-tests)
> +  - [`release.nix`](tests/release.nix): A derivation aggregating all tests
> +  - [`misc.nix`](tests/misc.nix): Evaluation unit tests for most sub-libraries
> +  - `*.sh`: Bash script that run tests for specific sub-libraries
> +  - Rest: Support files for the tests
> +- [`systems`](systems): The `lib.systems` sub-library, structured into a directory instead of a file due to its complexity
> +- [`path`](path): The `lib.path` sub-library including design document and tests

```suggestion
- [`path`](path): The `lib.path` sub-library, which includes tests as well as a document describing the design goals of `lib.path`
```
