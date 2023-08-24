From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Thu, 24 Aug 2023 10:32:15 +0000
Message-ID: <249251.rc1304131136@nixpkgs.nixlore.dev>
In-Reply-To: <249251.rc1303851783@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev> <249251.rc1303851783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#discussion_r1304131136
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,16 +1,16 @@
> [...]
>  
>  [Waf](https://waf.io) is a Python-based software building system.
>  
> -In Nixpkgs, `wafHook` overrides the default configure, build, and install phases.
> +In Nixpkgs, `waf.hook` overrides the default configure, build, and install phases.
>  
> -## Variables controlling wafHook
> +## Variables controlling waf.hook {#variablesControllingWafHook}

Oh, I think I understood now.
What is the path of least resistance? I plan to continue the refactor of this expression at https://github.com/NixOS/nixpkgs/pull/250889 (which includes changes on code outside waf)
