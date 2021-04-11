From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 17:29:07 +0000
Message-ID: <119096.rc611220529@nixpkgs.nixlore.dev>
In-Reply-To: <119096.rc611196375@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.rc611196375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611220529
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -82,8 +82,7 @@ in
>  
>      packages = mkOption {
>        type = types.listOf types.package;
> -      default = with pkgs.kbdKeymaps; [ dvp neo ];
> -      defaultText = "with pkgs.kbdKeymaps; [ dvp neo ]";

as written in the pr description, they are included in the new version of kbd

you can see that the tests still works
