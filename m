From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.tensorflow: 2.9.1 -> 2.10.0-rc0 (fix build)
Date: Tue, 09 Aug 2022 20:51:04 +0000
Message-ID: <185837.rc941791008@nixpkgs.nixlore.dev>
In-Reply-To: <185837.patch.161ea79c15e3@nixpkgs.nixlore.dev>
References: <185837@nixpkgs.nixlore.dev> <185837.patch.161ea79c15e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185837#discussion_r941791008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -374,7 +374,7 @@ let
>          if stdenv.isDarwin then
>            "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjrk="
>          else
> -          "sha256-teW6o9Fb4hUxmaHpQU2F+5ihE/DA+MIY8QaMEKMnFiE=";
> +          "sha256-zH3xNFEU2JR0Ww8bpD4mCiorGtao0WVPP4vklVMgS4A=";

Still need to fix the other checksums.
