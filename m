From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Fri, 08 Sep 2023 22:13:10 +0000
Message-ID: <253854.rc1320382333@nixpkgs.nixlore.dev>
In-Reply-To: <253854.rc1320371012@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev> <253854.rc1320371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#discussion_r1320382333
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -18,7 +18,7 @@ wafConfigurePhase() {
>  
>      local flagsArray=(
>          $prefixFlag
> -        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
> +        $configureFlags "${configureFlagsArray[@]}"

It was reverted by https://github.com/NixOS/nixpkgs/pull/252874, among other things.
