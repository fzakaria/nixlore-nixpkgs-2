From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 19:57:59 +0000
Message-ID: <141549.rc728402179@nixpkgs.nixlore.dev>
In-Reply-To: <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728402179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,6 +53,20 @@ in
>            '';
>        };
>  
> +    daemonConfig =
> +      mkOption {
> +        type = types.anything;

You could use `formats.json` here. See https://nixos.org/manual/nixos/unstable/#sec-settings-nix-representable
