From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configuration template: add hint to install editor
Date: Sat, 05 Dec 2020 06:30:21 +0000
Message-ID: <105771.rc536527282@nixpkgs.nixlore.dev>
In-Reply-To: <105771.patch.e8c4b71d31ef@nixpkgs.nixlore.dev>
References: <105771@nixpkgs.nixlore.dev> <105771.patch.e8c4b71d31ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105771#discussion_r536527282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -170,6 +170,7 @@ in
>          # List packages installed in system profile. To search, run:
>          # \$ nix search wget
>          # environment.systemPackages = with pkgs; [
> +        #   nano # don't forget to add an editor to edit configuration.nix!
>          #   wget vim

```suggestion
        #   nano vim # don't forget to add an editor to edit configuration.nix!
        #   wget
```
