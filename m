From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 06 Jul 2021 22:32:47 +0000
Message-ID: <126411.rc664918435@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc664901522@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc664901522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664918435
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -4,7 +4,7 @@
>  }:
>  
>  let
> -  version = "1.3.5";
> +  version = "1.3.6";
>  in
>  
>  stdenv.mkDerivation {

Is there a reason `rec` is preferred?
