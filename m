From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 05 May 2021 03:26:28 +0000
Message-ID: <105026.rc626231944@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc587172323@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc587172323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r626231944
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -377,6 +377,13 @@ rec {
>      };
>    };
>  
> +  apple-m1 = {
> +    gcc = {
> +      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
> +      cpu = "apple-a13";

Huh, that is weird. @thefloweringash does this help somewhere else?
