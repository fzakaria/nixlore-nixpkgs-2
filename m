From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Thu, 02 Feb 2023 06:52:36 +0000
Message-ID: <206559.rc1094110051@nixpkgs.nixlore.dev>
In-Reply-To: <206559.rc1093772498@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.rc1093772498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1094110051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -2,13 +2,15 @@ import ./make-test-python.nix ({ pkgs, ...} :
> [...]
> +
> +    [project]
> +    preferredScoreCreationMode=1
>  
>      [ui]
> -    application\startup\showTours=false
> -    application\startup\showStartCenter=false
> +    skippedVersion=4.0.1

Thanks for remembering this!
