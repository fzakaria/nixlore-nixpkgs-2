From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 17:10:58 +0000
Message-ID: <245394.rc1390255365@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1390255365
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -363,6 +377,20 @@ in
>          }
>          extraService
>        ])) extraServices)
> +
> +      # Work around 'pq: permission denied for schema public' with postgres v15, until a

thanks for the note here
