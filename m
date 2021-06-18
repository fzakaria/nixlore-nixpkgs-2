From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Fri, 18 Jun 2021 21:48:46 +0000
Message-ID: <123466.rc654690017@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc634303397@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc634303397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r654690017
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -12,15 +12,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "NIXOS=1" "INSTALL=install" "BINDIR=$(out)/sbin"
> -    "SYSTEMD_DIR=$(out)/lib/systemd/system"

@fmap Would you be available to comment on this topic, as you added this line? My guess would be it might be useful for running Nixpkgs' mdadm on a non-NixOS machine, but not using one myself I couldn't say for sure.
