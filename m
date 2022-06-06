From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update git.kernel.org/cgit homepage URLs
Date: Mon, 06 Jun 2022 21:02:48 +0000
Message-ID: <176405.rc890568180@nixpkgs.nixlore.dev>
In-Reply-To: <176405@nixpkgs.nixlore.dev>
References: <176405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176405#discussion_r890568180
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      description = "Configure MMC storage devices from userspace";
> -    homepage = "http://git.kernel.org/cgit/linux/kernel/git/cjb/mmc-utils.git/";
> +    homepage = "http://git.kernel.org/pub/scm/linux/kernel/git/cjb/mmc-utils.git/";

this repo seems to have moved to https://git.kernel.org/pub/scm/linux/kernel/git/cjb/mmc-utils-old.git, apparently without a replacement/new version anywhere
