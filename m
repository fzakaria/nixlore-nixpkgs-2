From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 17:26:03 +0000
Message-ID: <243758.rc1288942194@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288550645@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288550645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288942194
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
> [...]
> +- `prefixKey`
> +- `configureTargets`
> +- `enableParallelBuilding`
> +- `enableParallelInstalling`
> +- `buildFlags`
> +- `buildTargets`
> +- `installFlags`
> +- `installTargets`

I read now the rest of `waf/setup-hook.sh`, and I don't see a reason why would we support for instance both `installFlags` and `wafFlags`. How about supporting only `wafInstallFlags` and `wafBuildFlags`?
