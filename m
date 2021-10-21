From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linux_testing_bcachefs: upstream tarballs rather patchsets"
Date: Thu, 21 Oct 2021 06:00:34 +0000
Message-ID: <142399.rc733342824@nixpkgs.nixlore.dev>
In-Reply-To: <142399.patch.ec8f42f3970f@nixpkgs.nixlore.dev>
References: <142399@nixpkgs.nixlore.dev> <142399.patch.ec8f42f3970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142399#discussion_r733342824
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -22,21 +22,20 @@
>  
>  stdenv.mkDerivation {
>    pname = "bcachefs-tools";
> -  version = "unstable-2021-10-01";
> +  version = "unstable-2021-07-08";

This commit can be than reverted again in case bcachefs is bumped.
