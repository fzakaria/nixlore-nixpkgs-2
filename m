From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland: 22.1.1 -> 22.1.3
Date: Sat, 23 Jul 2022 19:20:59 +0000
Message-ID: <174926.rc928156455@nixpkgs.nixlore.dev>
In-Reply-To: <174926.patch.5061ccd1c2be@nixpkgs.nixlore.dev>
References: <174926@nixpkgs.nixlore.dev> <174926.patch.5061ccd1c2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174926#discussion_r928156455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -44,10 +44,10 @@
>  stdenv.mkDerivation rec {
>  
>    pname = "xwayland";
> -  version = "22.1.1";
> +  version = "22.1.3";
>    src = fetchurl {

```suggestion
  version = "22.1.3";

  src = fetchurl {
```
