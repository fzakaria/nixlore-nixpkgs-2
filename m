From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Mon, 27 Feb 2023 22:51:57 +0000
Message-ID: <218365.rc1119396864@nixpkgs.nixlore.dev>
In-Reply-To: <218365.patch.ee6517a91542@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev> <218365.patch.ee6517a91542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#discussion_r1119396864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -510,7 +510,6 @@ in
>        #seeks = 148; # removed 2020-06-21
>        prosody = 149;
>        i2pd = 150;
> -      systemd-coredump = 151;

This should have stayed as a comment
