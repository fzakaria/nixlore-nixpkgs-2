From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Mon, 28 Mar 2022 18:53:10 +0000
Message-ID: <161773.rc836748542@nixpkgs.nixlore.dev>
In-Reply-To: <161773.rc836718084@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.rc836718084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r836748542
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -1,16 +1,19 @@
> [...]
>  let
> +  # comments with variant added for update script
> +  # ./update-zen.py zen
>    zenVariant = {
> -    version = "5.17";
> -    suffix = "zen1";
> -    sha256 = "sha256-8DCcO2oPnwXjjm3PW7vNZKbB3S7XsEB/svAMhbPRJIo=";
> +    version = "5.17"; #zen

Fixed
