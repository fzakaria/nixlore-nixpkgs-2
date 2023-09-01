From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 08:52:51 +0000
Message-ID: <237439.rc1312763713@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1312763713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -0,0 +1,107 @@
> [...]
> +
> +- Only top-level packages.
> +  This excludes packages for other package sets like `pkgs.pythonPackages.*`.
> +
> +  Refer to the definition and documentation of the respective package set to figure out how such packages can be declared.
> +
> +## Validation
> +

```suggestion

Certain [rules](../test/nixpkgs-check-by-name/README.md#validity-checks) that apply to the `by-name` structure are checked in CI. The version of [`nixpkgs-check-by-name` tool](../test/nixpkgs-check-by-name) used, is the one that corresponds to the channel of the PR base branch.

```

I feel like this covers 99% of what readers need to know, except perhaps for running it locally, although I doubt that that's even needed. Maybe move the details to `.github/workflows/check-by-name.md`?
