From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 13:07:08 +0000
Message-ID: <208023.rc1061464190@nixpkgs.nixlore.dev>
In-Reply-To: <208023.patch.09726de86327@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.patch.09726de86327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061464190
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11585,6 +11585,8 @@ self: super: with self; {
>      unicorn-emu = pkgs.unicorn;
>    };
>  
> +  uni-curses = callPackage ../development/python-modules/uni-curses { };

This does not match `pname` attribute in the derivation.
