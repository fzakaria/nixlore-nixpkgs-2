From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Fri, 23 Apr 2021 03:13:56 +0000
Message-ID: <120173.rc618910018@nixpkgs.nixlore.dev>
In-Reply-To: <120173@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r618910018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -163,7 +163,7 @@ in
>          # List packages installed in system profile. To search, run:
>          # \$ nix search wget
>          # environment.systemPackages = with pkgs; [
> -        #   nano vim # don't forget to add an editor to edit configuration.nix!
> +        #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
>          #   wget

I think you included this commit by accident. Please drop it.
