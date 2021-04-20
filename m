From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configuration template: add hint to install editor
Date: Tue, 20 Apr 2021 20:41:49 +0000
Message-ID: <105771.rc617017811@nixpkgs.nixlore.dev>
In-Reply-To: <105771.rc617005818@nixpkgs.nixlore.dev>
References: <105771@nixpkgs.nixlore.dev> <105771.rc617005818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105771#discussion_r617017811
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -170,7 +170,8 @@ in
>          # List packages installed in system profile. To search, run:
>          # \$ nix search wget
>          # environment.systemPackages = with pkgs; [
> -        #   wget vim
> +        #   nano vim # don't forget to add an editor to edit configuration.nix!

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L45
