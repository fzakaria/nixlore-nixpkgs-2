From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Mon, 26 Dec 2022 22:16:21 +0000
Message-ID: <207453.rc1057353957@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057353957
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,73 @@
> +{ stdenv, lib, fetchurl, gnumake, libnetfilter_acct, libnetfilter_conntrack
> +, libnetfilter_log, libmnl, libnfnetlink, automake, autoconf, autogen, libtool
> +, pkg-config, libpcap, linuxdoc-tools, autoreconfHook }:

```suggestion
, pkg-config, libpcap, linuxdoc-tools, autoreconfHook, nixosTests }:
```
