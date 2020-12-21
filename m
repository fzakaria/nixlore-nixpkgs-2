From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 02:44:03 +0000
Message-ID: <89793.rc546482428@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.e0a848567343@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.e0a848567343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546482428
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>      "-Wno-error=format-truncation"
>      "-Wno-error=stringop-truncation"
>      "-Wno-error=format-overflow"
> +    "-Wno-error=stringop-overflow=8"

not your fault, but:
```
 pkgs/tools/networking/dhcp/default.nix:
	71: Wrong indent style found (tabs instead of spaces)
```
