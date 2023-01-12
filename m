From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Thu, 12 Jan 2023 15:41:07 +0000
Message-ID: <208685.rc1068282623@nixpkgs.nixlore.dev>
In-Reply-To: <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.patch.7af47c9877dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068282623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
> @@ -0,0 +1,26 @@
> +rec {
> +  BASEDIR="$NIX_BUILD_TOP";

Using NIX_BUILD_TOP should be avoided as much as possible. If it is embedded in the final result the build will fail.
