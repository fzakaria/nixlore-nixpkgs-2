From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Thu, 10 Aug 2023 00:34:00 +0000
Message-ID: <243758.rc1289393785@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288550645@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288550645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1289393785
X-GitHub-Login: AndersonTorres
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

You say, all flags should be  `waf`-prefixed?  Why?

The `wafFlags` are common  flags to be passed to build and install.

On the other hand, the script is a bit inconsistent.
