From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Fri, 17 Feb 2023 14:50:52 +0000
Message-ID: <197979.rc1109919861@nixpkgs.nixlore.dev>
In-Reply-To: <197979.rc1109892779@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev> <197979.rc1109892779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1109919861
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -52,6 +52,7 @@
>  , withIlbc ? withFullDeps
>  , withJack ? withFullDeps && !stdenv.isDarwin # Jack audio
>  , withLadspa ? withFullDeps # LADSPA audio filtering
> +, withLibplacebo ? withFullDeps # libplacebo video processing library

Good point, Vulkan is not really a thing on Darwin... Added.
