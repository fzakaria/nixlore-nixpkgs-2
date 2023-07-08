From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datadog-agent: 7.38.1 -> 7.45.1
Date: Sat, 08 Jul 2023 12:16:43 +0000
Message-ID: <242116.rc1257252148@nixpkgs.nixlore.dev>
In-Reply-To: <242116.rc1256331834@nixpkgs.nixlore.dev>
References: <242116@nixpkgs.nixlore.dev> <242116.rc1256331834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242116#discussion_r1257252148
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -35,7 +35,7 @@ let
>      cmakeFlags = ["-DBUILD_DEMO=OFF" "-DDISABLE_PYTHON2=ON"];
>    };
>  
> -in buildGoModule rec {
> +in buildGo118Module rec {

Can we use `buildGo119Module`? upstream seems to use go 1.19 https://github.com/DataDog/datadog-agent/blob/7.45.1/.go-version
