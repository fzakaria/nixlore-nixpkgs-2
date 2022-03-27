From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 15:08:44 +0000
Message-ID: <165846.rc835921298@nixpkgs.nixlore.dev>
In-Reply-To: <165846.rc835915844@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.rc835915844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835921298
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -10,27 +10,27 @@
>  , zlib
>  , vpnc-scripts
>  , PCSC
> -, head ? false
> -  , fetchFromGitLab
> -  , autoreconfHook
> +, unstable ? false

That's a good idea. I've reorganized everything in a default.nix/common.nix structure.
