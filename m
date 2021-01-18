From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Mon, 18 Jan 2021 02:37:03 +0000
Message-ID: <105739.rc559287191@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc557375086@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc557375086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r559287191
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -27,6 +27,17 @@ in
>          '';
>        };
>  
> +      enableDocker = mkOption {
> +        type = types.bool;
> +        default = true;

Discussed in https://github.com/NixOS/nixpkgs/pull/105739#discussion_r559244603
