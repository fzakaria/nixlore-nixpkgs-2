From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 14:06:07 +0000
Message-ID: <243758.rc1288541601@nixpkgs.nixlore.dev>
In-Reply-To: <243758.patch.0d4e38890f82@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.patch.0d4e38890f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288541601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
> [...]
> +Controls the flags passed to waf tool during build and install phases.
> +
> +### `dontAddWafCrossFlags` {#dontAddWafCrossFlags}
> +
> +When set to `true`, don't add cross compilation flags during configure phase.
> +
> +### Variables honored by wafHook {#variablesHonoredByWafHook}
> +

Maybe add here something like:

```markdown
Many variables commonly used by `stdenv.mkDerivation` are also honored by `wafHook`. 
```
