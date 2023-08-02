From: "RikudouSage" <RikudouSage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Wed, 02 Aug 2023 15:09:48 +0000
Message-ID: <245971.rc1282047807@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619095@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1282047807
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

That's the problem here - I just wanted to understand *why* to do the things. I'm happy to adhere to them if they are explained.
