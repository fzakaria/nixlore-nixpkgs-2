From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 18:08:09 +0000
Message-ID: <208023.rc1061756902@nixpkgs.nixlore.dev>
In-Reply-To: <208023.rc1061464190@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.rc1061464190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061756902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11585,6 +11585,8 @@ self: super: with self; {
>      unicorn-emu = pkgs.unicorn;
>    };
>  
> +  uni-curses = callPackage ../development/python-modules/uni-curses { };

```suggestion
  unicurses = callPackage ../development/python-modules/uni-curses { };
```
