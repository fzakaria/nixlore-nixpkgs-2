From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Tue, 24 Nov 2020 18:10:15 +0000
Message-ID: <104712.rc529779792@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc529239743@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc529239743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r529779792
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation  rec {
> +  pname = "DirBuster";
> +  version = "1.0-RC1";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/dirbuster/files/DirBuster%20%28jar%20%2B%20lists%29/${version}/${pname}-${version}.zip";

I've updated url, try it now.
