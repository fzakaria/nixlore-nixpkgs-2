From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 15:23:46 +0000
Message-ID: <143999.rc739838212@nixpkgs.nixlore.dev>
In-Reply-To: <143999.patch.576b42290034@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev> <143999.patch.576b42290034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999#discussion_r739838212
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32359,6 +32359,8 @@ with pkgs;
>      (import ../../nixos/lib/make-options-doc/default.nix)
>      ({ inherit pkgs lib; } // attrs);
>  
> +  options = callPackage ../tools/nix/options {};

Not sure about his name, wouldn't it be better to call it `nixos-options-flake` or something :thinking: ?
