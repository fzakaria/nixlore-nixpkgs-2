From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 24 Aug 2023 13:20:07 +0000
Message-ID: <251162.rc1304311917@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1304311917
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
> @@ -32,6 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
>      scdoc
>    ];
>  
> +  outputs = [

I don't think this formatting change is needed.
