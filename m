From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tvheadend: refactor and use python3
Date: Fri, 23 Dec 2022 16:36:39 +0000
Message-ID: <207118.rc1056485516@nixpkgs.nixlore.dev>
In-Reply-To: <207118.patch.b948496d975b@nixpkgs.nixlore.dev>
References: <207118@nixpkgs.nixlore.dev> <207118.patch.b948496d975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207118#discussion_r1056485516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
> @@ -80,13 +118,14 @@ in stdenv.mkDerivation {
> [...]
> -    description = "TV streaming server";
> +    description = "TV streaming server and digital video recorder";
>      longDescription = ''
> -        Tvheadend is a TV streaming server and recorder for Linux, FreeBSD and Android
> -        supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
> -        Tvheadend offers the HTTP (VLC, MPlayer), HTSP (Kodi, Movian) and SAT>IP streaming.'';
> +      Tvheadend is a TV streaming server for Linux supporting DVB-S,
> +      DVB-S2, DVB-C, DVB-T, ATSC, IPTV,SAT>IP and other formats

```suggestion
      DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and other formats
```
