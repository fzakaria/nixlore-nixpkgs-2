From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 16:01:36 +0000
Message-ID: <243758.rc1288815412@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288548222@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288548222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288815412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
>  # wafHook {#wafhook}
>  
> -Overrides the configure, build, and install phases. This will run the “waf” script used by many projects. If `wafPath` (default `./waf`) doesn’t exist, it will copy the version of waf available in Nixpkgs. `wafFlags` can be used to pass flags to the waf script.
> +[Waf](https://waf.io) is a Python-based software building system.
> +
> +In Nixpkgs, `wafHook` overrides the default configure, build, and install phases.

Curiously, DDGing a bit I found that Samba does explain a bit about cross-compilation:

https://wiki.samba.org/index.php/Waf#cross-compiling

https://wiki.samba.org/index.php/BuildsystemUseAndWhy
