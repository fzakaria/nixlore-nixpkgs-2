From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: remove package and module on upstream maintainer request
Date: Tue, 04 Jul 2023 12:16:01 +0000
Message-ID: <241462.rc1251952010@nixpkgs.nixlore.dev>
In-Reply-To: <241462.patch.d35df28f6520@nixpkgs.nixlore.dev>
References: <241462@nixpkgs.nixlore.dev> <241462.patch.d35df28f6520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241462#discussion_r1251952010
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -54,7 +54,8 @@ in
>      (mkRemovedOptionModule [ "services" "chronos" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "couchpotato" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "dd-agent" ] "dd-agent was removed from nixpkgs in favor of the newer datadog-agent.")
> -    (mkRemovedOptionModule [ "services" "dnscrypt-proxy" ] "Use services.dnscrypt-proxy2 instead")
> +    (mkRemovedOptionModule [ "services" "ddclient" ] "dd-agent was removed from nixpkgs in favor of the newer datadog-agent.")

you mixed up the renames
