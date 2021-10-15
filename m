From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Fri, 15 Oct 2021 15:06:24 +0000
Message-ID: <140994.rc729904466@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r729904466
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/arptables/default.nix b/pkgs/os-specific/linux/arptables/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchzip }:
> +let
> +  pname = "arptables";
> +  version = "0.0.5";
> +in
> +stdenv.mkDerivation  {
> +  inherit pname;
> +  inherit version;

Same for other packages.

```suggestion
stdenv.mkDerivation rec {
  pname = "arptables";
  version = "0.0.5";
```
