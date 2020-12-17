From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexRaw: 1.21.0.3711-b509cc236 -> 1.21.1.3795-ee64ab56f
Date: Thu, 17 Dec 2020 11:56:43 +0000
Message-ID: <107029.rc545033879@nixpkgs.nixlore.dev>
In-Reply-To: <107029.rc545022384@nixpkgs.nixlore.dev>
References: <107029@nixpkgs.nixlore.dev> <107029.rc545022384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107029#discussion_r545033879
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
> @@ -12,16 +12,16 @@
> [...]
>    src = if stdenv.hostPlatform.system == "aarch64-linux" then fetchurl {
>      url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_arm64.deb";
> -    sha256 = "0nhxxfcds3byhbz8gsd9107diy182m33xbcc8jgi78hwfadyjj7h";
> +    sha256 = "1k4ayb5jygi9g78703r1z4y4m0mp66m6jc72zj4zqk4xckzvjf4f";
>    } else fetchurl {
>      url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
> -    sha256 = "0izsmcc337paakz1nqfsr78s097sxyxy3kbs43qpzpx7w5wshynb";
> +    sha256 = "0qfc5k9sgi465pgrhv8nbm5p7s4wdpaljj54m2i7hfydva8ws8ci";

Are you sure?

`nix-prefetch-url` seems to give me the same result:

```
$ nix-prefetch-url https://downloads.plex.tv/plex-media-server-new/1.21.1.3795-ee64ab56f/debian/plexmediaserver_1.21.1.3795-ee64ab56f_amd64.deb
[77.7 MiB DL]
path is '/nix/store/pvgnnzlwbs67c6jmmhqsyhs8mkgv20gn-plexmediaserver_1.21.1.3795-ee64ab56f_amd64.deb'
0qfc5k9sgi465pgrhv8nbm5p7s4wdpaljj54m2i7hfydva8ws8ci
```
