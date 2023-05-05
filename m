From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offzip: init at 0.4.1
Date: Fri, 05 May 2023 10:34:58 +0000
Message-ID: <229819.rc1185941403@nixpkgs.nixlore.dev>
In-Reply-To: <229819.patch.12939b2d6ed7@nixpkgs.nixlore.dev>
References: <229819@nixpkgs.nixlore.dev> <229819.patch.12939b2d6ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229819#discussion_r1185941403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/offzip/default.nix b/pkgs/tools/compression/offzip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "offzip";
> +  version = "0.4.1";
> +
> +  src = fetchzip {
> +    url = "https://aluigi.altervista.org/mytoolz/offzip.zip";

I believe this URL needs some `archive.org` trick, given that it does not parameterize the version.
