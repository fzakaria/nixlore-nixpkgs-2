From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sat, 12 Dec 2020 21:38:40 +0000
Message-ID: <95225.rc541785406@nixpkgs.nixlore.dev>
In-Reply-To: <95225.rc531381897@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.rc531381897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r541785406
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/combined.nix b/pkgs/tools/graphics/mangohud/combined.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  paths = [
> +    mangohud_32
> +  ] ++
> +  lib.lists.optionals
> +    stdenv.is64bit
> +    [ mangohud_64 ]
> +  ;

okay I think I manged to rebase without doing something horrible!
