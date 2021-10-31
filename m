From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 19:50:52 +0000
Message-ID: <143999.rc739868271@nixpkgs.nixlore.dev>
In-Reply-To: <143999.rc739838212@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev> <143999.rc739838212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999#discussion_r739868271
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32359,6 +32359,8 @@ with pkgs;
>      (import ../../nixos/lib/make-options-doc/default.nix)
>      ({ inherit pkgs lib; } // attrs);
>  
> +  options = callPackage ../tools/nix/options {};

changed to nix-option
