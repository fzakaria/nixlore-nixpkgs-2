From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Thu, 29 Jun 2023 10:42:36 +0000
Message-ID: <218280.rc1246453411@nixpkgs.nixlore.dev>
In-Reply-To: <218280.rc1118002768@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev> <218280.rc1118002768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#discussion_r1246453411
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
> @@ -21,8 +21,11 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--enable-reproducible"
>      "--enable-systemd"
> +    "sysconfdir=/etc/powerdns-recursor"

See the latest commit :-)
