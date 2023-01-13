From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 12:59:10 +0000
Message-ID: <208685.rc1069413909@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068282623@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068282623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069413909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
> @@ -0,0 +1,26 @@
> +rec {
> +  BASEDIR="$NIX_BUILD_TOP";

Usually using a relative path is preferred.
