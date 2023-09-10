From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fixup zig and waf hooks documentations
Date: Sun, 10 Sep 2023 19:21:23 +0000
Message-ID: <254388.rc1320848470@nixpkgs.nixlore.dev>
In-Reply-To: <254388.rc1320844480@nixpkgs.nixlore.dev>
References: <254388@nixpkgs.nixlore.dev> <254388.rc1320844480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254388#discussion_r1320848470
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,50 +1,58 @@
> [...]
> -## Variables controlling waf.hook {#variablesControllingWafHook}
> +## Variables controlling wafHook {#waf-hook-variables-controlling}
>  
> -### `wafPath` {#wafPath}
> +### `wafHook` Exclusive Variables {#waf-hook-exclusive-variables}
>  
> -Location of the `waf` tool. It defaults to `./waf`, to honor software projects that include it directly inside their source trees.
> +The variables below are exclusive of `wafHook`.

I could swear that I did this.
