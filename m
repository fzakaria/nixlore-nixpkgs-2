From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raven-reader: init at 1.0.72
Date: Tue, 10 May 2022 15:26:56 +0000
Message-ID: <172021.rc869381408@nixpkgs.nixlore.dev>
In-Reply-To: <172021.rc868041856@nixpkgs.nixlore.dev>
References: <172021@nixpkgs.nixlore.dev> <172021.rc868041856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172021#discussion_r869381408
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/raven-reader/default.nix b/pkgs/applications/networking/newsreaders/raven-reader/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "raven-reader";
> +  version = "1.0.72";
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/hello-efficiency-inc/${pname}/releases/download/v${version}/Raven-Reader-${version}.AppImage";

Could you elaborate on why this is better? Isn't it better (less redundancy) or at least as good to substitute with the already defined `pname`?
