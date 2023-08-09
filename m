From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 14:02:15 +0000
Message-ID: <243758.rc1288535545@nixpkgs.nixlore.dev>
In-Reply-To: <243758.patch.0d4e38890f82@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.patch.0d4e38890f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288535545
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
> [...]
> +
> +## Variables controlling wafHook
> +
> +### `wafPath` {#wafPath}
> +
> +Location of the `waf` tool. It defaults to `./waf`, to honor software projects that include it directly inside their source trees.
> +
> +If `wafPath` doesn't exist, then `wafHook` will copy the `waf` provided from Nixpkgs to it.

```suggestion
If `wafPath` doesn't exist and `./waf` doesn't exist, then `wafHook` will copy the `waf` provided from Nixpkgs to it.
```
