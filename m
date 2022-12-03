From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sat, 03 Dec 2022 15:57:52 +0000
Message-ID: <203916.rc1038802263@nixpkgs.nixlore.dev>
In-Reply-To: <203916.rc1038801169@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.rc1038801169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1038802263
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl
> +, linux-pam, libxcrypt
> +}:

Can I keep the current formatting? :)
The other suggested variants have been fixed.
