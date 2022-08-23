From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Tue, 23 Aug 2022 12:12:39 +0000
Message-ID: <183983.rc952534502@nixpkgs.nixlore.dev>
In-Reply-To: <183983.rc951734930@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev> <183983.rc951734930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#discussion_r952534502
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncine/default.nix b/pkgs/development/libraries/ncine/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "INSTALL_ROOT=$(out)"
> +  ] ++ optional stdenv.cc.isClang "CC=clang";
> +
> +  preInstall = "mkdir -p $out/{bin,lib,man/man1,man/man3,include/gsm}";
> +
> +  parallelBuild = false;
> +
> +  meta = with lib; {

I just noticed this. Maybe I've mistakenly executed `git add .` without changing the branch or something. Thank you.
