From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 10:12:49 +0000
Message-ID: <121713.rc626440259@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc626405803@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc626405803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626440259
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,233 @@
> [...]
> +   args <- getArgs
> +   case args of
> +      ["get-report"] -> getBuildReports
> +      ["ping-maintainers"] -> printMaintainerPing
> +      ["mark-broken-list"] -> printMarkBrokenList
> +      _ -> putStrLn "Usage: get-report | ping-maintainers | mark-broken-list"
> +
> +reportFileName = "haskell-updates-build-report.json"

Good idea. Allthough that increases the dependency footprint of the script, I will do it.
