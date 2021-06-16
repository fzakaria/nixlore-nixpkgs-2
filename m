From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _389-ds-base: 1.3.9.1 -> 2.0.5
Date: Wed, 16 Jun 2021 22:10:56 +0000
Message-ID: <126641.rc653090044@nixpkgs.nixlore.dev>
In-Reply-To: <126641.rc650414734@nixpkgs.nixlore.dev>
References: <126641@nixpkgs.nixlore.dev> <126641.rc650414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126641#discussion_r653090044
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
> @@ -1,32 +1,108 @@
> [...]
> +
> +, enableDna ? true
> +, enableLdapi ? true
> +, enableAutobind ? false
> +, enableAutoDnSuffix ? false
> +, enableBitwise ? true
> +, enableAcctPolicy ? true
> +, enablePosixWinsync ? true

I tested toggling them in a number of combinations and they all built fine.

I followed the enable / disable pattern from the fedora pkg.
