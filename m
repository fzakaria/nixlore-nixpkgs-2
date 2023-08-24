From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Thu, 24 Aug 2023 09:35:24 +0000
Message-ID: <249251.rc1304067415@nixpkgs.nixlore.dev>
In-Reply-To: <249251.rc1303851783@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev> <249251.rc1303851783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#discussion_r1304067415
X-GitHub-Login: marsam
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

Sorry, I mean the build of the Nixpkgs Manual is failing on staging-next because this heading doesn't have an id https://github.com/NixOS/nixpkgs/actions/runs/5960199606/job/16167111983

So I think we need to add something like https://github.com/marsam/nixpkgs/commit/df0d6d6c0e210ffafd91f05774b5ab8b3e439605 or land this PR on staging-next
