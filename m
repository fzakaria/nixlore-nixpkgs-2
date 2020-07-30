From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Thu, 30 Jul 2020 04:21:24 +0000
Message-ID: <94123.rc462725689@nixpkgs.nixlore.dev>
In-Reply-To: <94123.patch.ab1f69b099d7@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.patch.ab1f69b099d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r462725689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go.rice/default.nix b/pkgs/tools/misc/go.rice/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "rice";
> +  version = "1.0.0";
> +
> +  name = "rice";

```suggestion
```
