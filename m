From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Sun, 15 Oct 2023 23:31:33 +0000
Message-ID: <254916.rc1359971589@nixpkgs.nixlore.dev>
In-Reply-To: <254916.rc1359896548@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.rc1359896548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1359971589
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/MaaAssistantArknights/package.nix b/pkgs/by-name/ma/MaaAssistantArknights/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +, maaVersion ? "4.23.3"
> +, maaSourceHash ? "sha256-A41kk1Xg9c/QZHOhyakcBULzsNTrsfnGYZ0df+MKWfc="
> +, }:
> +
> +let
> +
> +  fastdeploy = stdenv.mkDerivation rec {
> +

These is a customized version of Fastdeploy by MAA org，not the original version.

MaaCore will be exposed after maa-cli release after a commit requested by me that makes maa-cli independent from MaaCore.

This pr needs lots of work to do, after upstreams improve MAA these days.
