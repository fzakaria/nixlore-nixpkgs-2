From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mat2: init at 0.11.0
Date: Thu, 11 Jun 2020 22:18:53 +0000
Message-ID: <90160.rc439102389@nixpkgs.nixlore.dev>
In-Reply-To: <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev> <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160#discussion_r439102389
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3123,6 +3123,8 @@ in
>  
>    magic-vlsi = callPackage ../applications/science/electronics/magic-vlsi { };
>  
> +  mat2 = callPackage ../tools/graphics/mat2 {};

Graphics seems like a strange choice, this works for a variety of file types right?
