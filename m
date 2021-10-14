From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 17:32:08 +0000
Message-ID: <141451.rc729199765@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc728719153@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc728719153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r729199765
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -54,7 +59,7 @@ let
>      "wasm64-wasi" "wasm32-wasi"
>  
>      # Windows
> -    "x86_64-windows" "i686-windows"
> +    "x86_64-windows" "i686-windows" "aarch64-windows"

It isn't. Since @alyssais asked me to add sparc64 to every OS that supports it, I decided to flesh out the rest of the systems as well. I can revert this and maybe add it in a separate PR if it's cluttering this one.
