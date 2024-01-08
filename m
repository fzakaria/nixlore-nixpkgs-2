From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 08 Jan 2024 21:22:16 +0000
Message-ID: <247256.rc1445352172@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1445352172
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -91,88 +103,118 @@ in
>        };
>  
>        confDir = mkOption {
> -        type = types.path;

Please keep the type here, it is important to ensure we are passing the correct types.
