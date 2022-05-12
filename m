From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2690,992} -> {2725,1014}
Date: Thu, 12 May 2022 19:35:06 +0000
Message-ID: <172743.rc871744069@nixpkgs.nixlore.dev>
In-Reply-To: <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
References: <172743@nixpkgs.nixlore.dev> <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172743#discussion_r871744069
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
> @@ -1,22 +1,27 @@
>  { branch ? "mainline"
>  , libsForQt5
>  , fetchFromGitHub
> +, fetchurl
>  }:
>  
>  let
>    # Fetched from https://api.yuzu-emu.org/gamedb, last updated 2022-03-23.

You should update the date on this comment
