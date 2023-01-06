From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 06 Jan 2023 21:51:14 +0000
Message-ID: <207308.rc1063832600@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1063832600
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -131,13 +160,15 @@ rec {
>      nativeVersion = "0.22-milestone-24";
>      sha256 = "0jwycvzv8a5v2bhg5d8zccr2csr3sf9y5mrr9d2ap44p09a8r9kv";
>      defaultJava = jdk17;
> +    hasToolchainSupport = true;

with my previous suggestion this could be removed
