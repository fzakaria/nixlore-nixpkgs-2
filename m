From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:58:41 +0000
Message-ID: <140994.rc750248008@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.f53133d64c22@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.f53133d64c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750248008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfacct/default.nix b/pkgs/os-specific/linux/nfacct/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, pkg-config, libnetfilter_acct, libmnl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nfacct";
> +  version = "1.0.2";
> +
> +  src = fetchurl {
> +    url = "https://netfilter.org/projects/${pname}/files/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://netfilter.org/projects/nfacct/files/nfacct-${version}.tar.bz2";
```

This makes it easier to browse the URL in the browser while reviewing.
