From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oguri: reduce supported platforms
Date: Sat, 18 Feb 2023 04:29:31 +0000
Message-ID: <216800.rc1110574310@nixpkgs.nixlore.dev>
In-Reply-To: <216800.patch.358fa30bafdd@nixpkgs.nixlore.dev>
References: <216800@nixpkgs.nixlore.dev> <216800.patch.358fa30bafdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216800#discussion_r1110574310
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/oguri/default.nix b/pkgs/tools/wayland/oguri/default.nix
> @@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
>      description = "A very nice animated wallpaper daemon for Wayland compositors";
>      license = licenses.mit;
>      maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

```suggestion
   inherit (wayland.meta) platforms;
```
