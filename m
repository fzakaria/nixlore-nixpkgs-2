From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: remove serialSpeed option
Date: Thu, 18 Nov 2021 20:28:56 +0000
Message-ID: <146525.rc752601976@nixpkgs.nixlore.dev>
In-Reply-To: <146525.patch.1331b3d252e9@nixpkgs.nixlore.dev>
References: <146525@nixpkgs.nixlore.dev> <146525.patch.1331b3d252e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146525#discussion_r752601976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -92,17 +92,6 @@ in
>          '';
>        };
>  
> -      serialSpeed = mkOption {

How would one set serial speed than?
