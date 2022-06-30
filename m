From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.10.{4,6} -> 5.11.1
Date: Thu, 30 Jun 2022 05:59:52 +0000
Message-ID: <178587.rc910636543@nixpkgs.nixlore.dev>
In-Reply-To: <178587.patch.21074029d391@nixpkgs.nixlore.dev>
References: <178587@nixpkgs.nixlore.dev> <178587.patch.21074029d391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178587#discussion_r910636543
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -44,23 +45,23 @@ let
> [...]
>    # Zoom versions are released at different times for each platform
>    version = {
> -    aarch64-darwin = "5.10.4.6592";
> -    x86_64-darwin = "5.10.4.6592";
> -    x86_64-linux = "5.10.6.3192";
> +    aarch64-darwin = "5.11.1.8356";
> +    x86_64-darwin = "5.11.1.8356";
> +    x86_64-linux = "5.11.0.3540";

According to https://zoom.us/download?os=linux there's a 5.11.1 Linux version.
