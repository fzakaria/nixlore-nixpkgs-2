From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Sat, 09 Sep 2023 06:28:55 +0000
Message-ID: <253854.rc1320496413@nixpkgs.nixlore.dev>
In-Reply-To: <253854.rc1320371012@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev> <253854.rc1320371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#discussion_r1320496413
X-GitHub-Login: yu-re-ka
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

#254182
