From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:56:15 +0000
Message-ID: <140994.rc750245897@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750245897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/arptables/default.nix b/pkgs/os-specific/linux/arptables/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arptables";
> +  version = "0.0.5";
> +
> +  src = fetchzip {
> +    url = "http://ftp.netfilter.org/pub/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://www.netfilter.org/pub/arptables/arptables-${version}.tar.gz";
```
