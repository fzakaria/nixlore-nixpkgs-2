From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.25.1 -> 1.26.0
Date: Sat, 18 Mar 2023 05:30:44 +0000
Message-ID: <221203.rc1140938968@nixpkgs.nixlore.dev>
In-Reply-To: <221203.patch.4c76574011c1@nixpkgs.nixlore.dev>
References: <221203@nixpkgs.nixlore.dev> <221203.patch.4c76574011c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221203#discussion_r1140938968
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
> @@ -1,8 +1,10 @@
> -{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
> +{ lib, buildGo120Module, fetchFromGitHub, nixosTests }:
>  
> -buildGoModule rec {
> +# Upgraded from buildGo119Module to fix a test failure, switch back to
> +# buildGoModule once go1.20 is the default.

It is the default now.
