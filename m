From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:41:47 +0000
Message-ID: <245971.rc1278622061@nixpkgs.nixlore.dev>
In-Reply-To: <245971.rc1278619095@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.rc1278619095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278622061
X-GitHub-Login: drupol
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

I'm voluntarily dedicating my time to numerous projects, this one included.

Please don't hesitate to suggest improved phrasing where you see fit. English is not my first language, so there may be occasions when I don't communicate as effectively as I'd like. Constructive feedback on my communication style is always welcome.

Lastly, remember that each project you contribute to through a PR will have its own set of rules and best practices. If you're not prepared to adhere to them, I kindly ask that you refrain from contributing to prevent any unnecessary explanations of fundamental principles.

Thank you.
