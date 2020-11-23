From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iannix: 2016-01-31 -> 0.9.20-b
Date: Mon, 23 Nov 2020 10:15:48 +0000
Message-ID: <104447.rc528594987@nixpkgs.nixlore.dev>
In-Reply-To: <104447.patch.bfaf30c5e7d0@nixpkgs.nixlore.dev>
References: <104447@nixpkgs.nixlore.dev> <104447.patch.bfaf30c5e7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104447#discussion_r528594987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iannix/default.nix b/pkgs/applications/audio/iannix/default.nix
> @@ -20,11 +21,11 @@ mkDerivation {
> [...]
> +    description = "Graphical open-source sequencer";
>      homepage = "https://www.iannix.org/";
> -    license = stdenv.lib.licenses.lgpl3;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = [ stdenv.lib.maintainers.nico202 ];
> +    license = licenses.lgpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.nico202 ];

```suggestion
    maintainers = with maintainers; [ nico202 ];
```
