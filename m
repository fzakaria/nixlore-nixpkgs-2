From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Fri, 04 Nov 2022 14:22:56 +0000
Message-ID: <191974.rc1014082445@nixpkgs.nixlore.dev>
In-Reply-To: <191974.rc1002765040@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev> <191974.rc1002765040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#discussion_r1014082445
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/btrbk-doas.nix b/nixos/tests/btrbk-doas.nix
> @@ -0,0 +1,114 @@
> [...]
> +    publicKey = ''
> +      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHHxQHThDpD9/AMWNqQer3Tg9gXMb2lTZMn0pelo8xyv
> +    '';
> +  in
> +  {
> +    name = "btrbk-doas";
> +    meta = with pkgs.lib; {
> +      maintainers = with maintainers; [ symphorien tu-maurice ];

You also added @symphorien as a maintainer. Just wanna double check if it's intentional.
