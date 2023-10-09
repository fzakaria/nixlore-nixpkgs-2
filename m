From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev-gothic: init at 1.3.1
Date: Mon, 09 Oct 2023 18:13:58 +0000
Message-ID: <259843.rc1350646531@nixpkgs.nixlore.dev>
In-Reply-To: <259843@nixpkgs.nixlore.dev>
References: <259843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259843#discussion_r1350646531
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-gothic-font/package.nix b/pkgs/by-name/ud/udev-gothic-font/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "udev-gothic-font";
> +  version = "1.3.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/yuru7/udev-gothic/releases/download/v${version}/UDEVGothic_v${version}.zip";
> +    sha256 = "1ka4lmi46d3zqvdagxm1l7wm36b75w80ipjsngj2zffnfx3s8msv";

Please use `hash = ...` instead.
