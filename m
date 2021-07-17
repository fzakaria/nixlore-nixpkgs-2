From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Sat, 17 Jul 2021 23:05:09 +0000
Message-ID: <130285.rc671753793@nixpkgs.nixlore.dev>
In-Reply-To: <130285.rc671739493@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev> <130285.rc671739493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#discussion_r671753793
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cgoban";
> +  version = "3.5.23";
> +
> +  nativeBuildInputs = [ adoptopenjdk-jre-bin makeWrapper ];
> +
> +  src = fetchurl {
> +    url = "http://files.gokgs.com/javaBin/cgoban.jar";

It does not. It does exist already on `web.archive.org`, and I had wayback recrawl the file (http://web.archive.org/web/20210717230228/https://files.gokgs.com/javaBin/cgoban.jar). How do I find the programmatic URL for downloading it?
