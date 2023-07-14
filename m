From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for Nvidia Bluefield 2 SmartNIC/DPU as compilation target
Date: Fri, 14 Jul 2023 14:00:26 +0000
Message-ID: <243435.rc1263772691@nixpkgs.nixlore.dev>
In-Reply-To: <243435.rc1263657858@nixpkgs.nixlore.dev>
References: <243435@nixpkgs.nixlore.dev> <243435.rc1263657858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243435#discussion_r1263772691
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -209,6 +209,14 @@ rec {
>    # Legacy attribute, for compatibility with existing configs only.
>    raspberrypi2 = armv7l-hf-multiplatform;
>  
> +  # Nvidia Bluefield 2 (w. crypto support)
> +  bluefield2 = {
> +    gcc = {

I compiled ripgrep for bluefield2, which first compiled the rust compiler with an aarch64 target enabled and then ripgrep. It seemed to work.
