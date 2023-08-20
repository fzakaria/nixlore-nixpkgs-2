From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: 0.6 -> 0.7
Date: Sun, 20 Aug 2023 15:11:46 +0000
Message-ID: <250367.rc1299393420@nixpkgs.nixlore.dev>
In-Reply-To: <250367.patch.a1b9505d43cd@nixpkgs.nixlore.dev>
References: <250367@nixpkgs.nixlore.dev> <250367.patch.a1b9505d43cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250367#discussion_r1299393420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vial/default.nix b/pkgs/tools/misc/vial/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "0.6";
> +  version = "0.7";
>    pname = "Vial";
>  
>    src = fetchurl {
>      url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
> -    sha256 = "sha256-2EapikmY79KQdoHnz1A7gErVXBN8D80r1GJMKQ5gIM0=";
> +    sha256 = "sha256-IvOjwboxc3KRKUMXW3dWoHMy8Oh7NGsu0GIJcLZ6WR8=";

```suggestion
    hash = "sha256-IvOjwboxc3KRKUMXW3dWoHMy8Oh7NGsu0GIJcLZ6WR8=";
```
