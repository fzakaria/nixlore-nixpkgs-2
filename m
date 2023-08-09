From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 15:10:26 +0000
Message-ID: <243758.rc1288691700@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288537330@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288537330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288691700
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
> [...]
> +
> +### `wafFlags` {#wafFlags}
> +
> +Controls the flags passed to waf tool during build and install phases.
> +
> +### `dontAddWafCrossFlags` {#dontAddWafCrossFlags}
> +
> +When set to `true`, don't add cross compilation flags during configure phase.

It was present in the script already.

But you have a good point. I will push a warning on this documentation about this lack of cross-compilation support.
