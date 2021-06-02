From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spidermonkey: Add riscv64 support
Date: Wed, 02 Jun 2021 00:14:18 +0000
Message-ID: <125301.rc643565539@nixpkgs.nixlore.dev>
In-Reply-To: <125301.rc643561234@nixpkgs.nixlore.dev>
References: <125301@nixpkgs.nixlore.dev> <125301.rc643561234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125301#discussion_r643565539
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -27,6 +27,18 @@ stdenv.mkDerivation rec {
>      sha256 = "0451hhjrj9hb6limxim7sbhvw4gs6dd2gmnfxjjx07z3wbgdzwhw";
>    };
>  
> +  patches = []
> +    ++ lib.optionals stdenv.hostPlatform.isRiscV [

Ok, I've made the patch unconditional and rebased to staging.
