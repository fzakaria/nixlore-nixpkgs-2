From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell: make some hydra perf related workarounds convenient
Date: Sun, 03 Sep 2023 20:44:05 +0000
Message-ID: <253170.rc1314314226@nixpkgs.nixlore.dev>
In-Reply-To: <253170.patch.71cbb538a5b9@nixpkgs.nixlore.dev>
References: <253170@nixpkgs.nixlore.dev> <253170.patch.71cbb538a5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253170#discussion_r1314314226
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -187,7 +202,7 @@ hydraQuery responseType option query =
>           (foldl' (/:) (https "hydra.nixos.org") query)
>           NoReqBody
>           responseType
> -         (header "User-Agent" "hydra-report.hs/v1 (nixpkgs;maintainers/scripts/haskell)" <> option)
> +         (header "User-Agent" "hydra-report.hs/v1 (nixpkgs;maintainers/scripts/haskell) pls fix https://github.com/NixOS/nixos-org-configurations/issues/270" <> option)

<3
