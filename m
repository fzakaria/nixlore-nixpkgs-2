From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Fri, 27 Nov 2020 04:53:52 +0000
Message-ID: <95225.rc531381897@nixpkgs.nixlore.dev>
In-Reply-To: <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r531381897
X-GitHub-Login: Atemu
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

Could you put these onto a single or two lines? It looks a bit ugly (especially the lone `;`) and we're not even close to 80chars.
