From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 09:16:10 +0000
Message-ID: <121713.rc626404726@nixpkgs.nixlore.dev>
In-Reply-To: <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626404726
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,233 @@
> [...]
> +         ]
> +            <> optionalList "#### Maintained haskellPackages with build failure" (maintainedList failedMaintainedBuilds)
> +            <> optionalList "#### Maintained haskellPackages with failed dependency" (maintainedList failedMaintainedDependencies)
> +            <> optionalHideableList "#### Unmaintained haskellPackages with build failure" (unmaintainedList failedPackageBuilds)
> +            <> optionalHideableList "#### Unmaintained haskellPackages with failed dependency" (unmaintainedList failedPackageDependencies)
> +            <> optionalHideableList "#### Other jobs with build failure" (unmaintainedList failedJobBuilds)
> +            <> optionalHideableList "#### Other jobs with failed dependency" (unmaintainedList failedJobDependencies)
> +            <> ["*Report generated with [maintainers/scripts/haskell/hydra-report.hs](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/hydra-report.sh)*"]

```suggestion
            <> ["*Report generated with [maintainers/scripts/haskell/hydra-report.hs](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/hydra-report.hs)*"]
```
