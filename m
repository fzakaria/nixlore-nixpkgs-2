From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 12:11:31 +0000
Message-ID: <181863.rc923302030@nixpkgs.nixlore.dev>
In-Reply-To: <181863.rc922881331@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.rc922881331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923302030
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "RCPTT";
> +  version = "2.5.3" ;
> +  name = "${pname}-${version}";
> +  src = fetchzip {
> +    url = "https://download.eclipse.org/rcptt/release/${version}/ide/rcptt.ide-${version}-linux.gtk.x86_64.zip";

Gotcha.
