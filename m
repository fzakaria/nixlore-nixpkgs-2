From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 08:24:46 +0000
Message-ID: <253218.rc1314600288@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1314553175@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1314553175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1314600288
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -38,8 +38,8 @@ rec {
>    src = fetchFromGitHub {
>      owner = "PrismLauncher";
>      repo = "PrismLauncher";
> -    rev = version;
> -    sha256 = "sha256-RArg60S91YKp1Mt97a5JNfBEOf2cmuX4pK3VAx2WfqM=";
> +    rev = "caf925cbad6cbd2f09ec2e55526b072b7958c5d5";

That was an accident, I will fix.
