From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Sun, 14 Mar 2021 16:14:14 +0000
Message-ID: <116287.rc593924004@nixpkgs.nixlore.dev>
In-Reply-To: <116287.patch.fab960816311@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev> <116287.patch.fab960816311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#discussion_r593924004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gpt2tc/default.nix b/pkgs/tools/text/gpt2tc/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchurl, autoPatchelfHook, python3 }:
> +
> +stdenv.mkDerivation {
> +  pname = "gpt2tc";
> +  version = "2020-12-30";
> +
> +  src = fetchurl {
> +    url = "https://bellard.org/nncp/gpt2tc-2020-12-30.tar.gz";

```suggestion
    url = "https://bellard.org/nncp/gpt2tc-${version}.tar.gz";
```
