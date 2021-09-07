From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mylvmbackup: init at 0.16
Date: Tue, 07 Sep 2021 21:44:44 +0000
Message-ID: <136500.rc703868856@nixpkgs.nixlore.dev>
In-Reply-To: <136500.rc703858281@nixpkgs.nixlore.dev>
References: <136500@nixpkgs.nixlore.dev> <136500.rc703858281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136500#discussion_r703868856
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mylvmbackup/default.nix b/pkgs/tools/backup/mylvmbackup/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mylvmbackup";
> +  version = "0.16";
> +
> +  src = fetchurl {
> +    url = "${meta.homepage}/${pname}-${version}.tar.gz";

https://github.com/NixOS/nixpkgs/pull/137033
