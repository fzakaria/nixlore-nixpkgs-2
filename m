From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Sun, 03 Jan 2021 20:11:09 +0000
Message-ID: <108338.rc551049096@nixpkgs.nixlore.dev>
In-Reply-To: <108338.rc551040838@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev> <108338.rc551040838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#discussion_r551049096
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -39,6 +39,29 @@ in
>      '';
>    };
>  
> +  # Check that specialisations create corresponding boot entries.

Ack.
