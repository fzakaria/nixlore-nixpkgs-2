From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:59:39 +0000
Message-ID: <140994.rc750248792@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750248792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchurl, pkg-config, libnfnetlink,
> +  libnetfilter_log, libnetfilter_conntrack, libnetfilter_acct,
> +  libmnl }:

```suggestion
{ lib, stdenv, fetchurl, pkg-config, libnfnetlink
, libnetfilter_log, libnetfilter_conntrack, libnetfilter_acct
, libmnl
}:
```
