From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Tue, 14 Sep 2021 19:15:39 +0000
Message-ID: <127933.rc708560130@nixpkgs.nixlore.dev>
In-Reply-To: <127933.rc689816033@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.rc689816033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r708560130
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -4,15 +4,14 @@
>  , # Ignored
>    config ? null
>  , # Nixpkgs, for qemu, lib and more
> -  pkgs
> +  pkgs, lib

I can confirm `nixos-build-vms` works fine.
