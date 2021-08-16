From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Mon, 16 Aug 2021 19:53:42 +0000
Message-ID: <127933.rc689816033@nixpkgs.nixlore.dev>
In-Reply-To: <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r689816033
X-GitHub-Login: andir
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

Is this change compatible with all the callers? I am concerned about `nixos-build-vms` here.
