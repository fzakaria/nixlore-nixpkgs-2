From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 18:03:11 +0000
Message-ID: <122728.rc640852261@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640852261
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +commands.  First check which packages are broken:
> +
> +```console
> +$ maintainers/scripts/haskell/hydra-report.hs get-report
> +$ maintainers/scripts/haskell/hydra-report.hs mark-broken-list
> +```
> +
> +This shows a list of packages that reported broken on `x86_64-linux` on Hydra.

```suggestion
This shows a list of packages that reported a build failure on `x86_64-linux` on Hydra.
```
