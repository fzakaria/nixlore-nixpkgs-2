From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 10:52:38 +0000
Message-ID: <123426.rc634265851@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634265851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "brscan5";
> +  version = "1.2.6-0";
> +  src = {
> +    "i686-linux" = fetchurl {
> +      url = "http://download.brother.com/welcome/dlf104033/${pname}-${version}.i386.deb";
> +      sha256 = lib.fakeHash;

Missing hash.
