From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:07:39 +0000
Message-ID: <120015.rc694664641@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.69870732ed9f@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.69870732ed9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694664641
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -34,6 +34,7 @@ in
>  
>  {
>    inherit (eval) pkgs config options;
> +  inherit vmConfig;

Is this a leftover from debugging/still working? I don't think it is technically required, is it?
