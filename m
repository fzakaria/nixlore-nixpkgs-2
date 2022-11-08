From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sum: unstable-2018-06-11 -> 20190724
Date: Tue, 08 Nov 2022 11:17:23 +0000
Message-ID: <198456.rc1016484262@nixpkgs.nixlore.dev>
In-Reply-To: <198456.patch.255c80e19173@nixpkgs.nixlore.dev>
References: <198456@nixpkgs.nixlore.dev> <198456.patch.255c80e19173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198456#discussion_r1016484262
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
> @@ -2,15 +2,15 @@
>  
>  with lib;
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
