From: "RikudouSage" <RikudouSage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:39:45 +0000
Message-ID: <245971.rc1278621853@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619095@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278621853
X-GitHub-Login: RikudouSage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gog-downloader/default.nix b/pkgs/tools/games/gog-downloader/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  hash = "0kv09vmrz6dcjvaf2sw89cpb14wdr01r1kkzg84szfxwzr5bcc9p";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version hash;
> +
> +  src = fetchurl {
> +    url = "https://github.com/RikudouSage/GogDownloader/releases/download/v${version}/gog-downloader";
> +    sha256 = hash;

Yeah, consistency, sure. Side note, "do as I say because I said so" doesn't really help people understand your point.
