From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Wed, 07 Jul 2021 19:40:11 +0000
Message-ID: <128970.rc665656432@nixpkgs.nixlore.dev>
In-Reply-To: <128970.rc664953696@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.rc664953696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r665656432
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan.nix b/pkgs/desktops/arcan/arcan.nix
> @@ -0,0 +1,157 @@
> [...]
> +    substituteInPlace ./src/CMakeLists.txt --replace "SETUID" "# SETUID"
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +    pkg-config
> +  ] ++ lib.optional buildManPages [

Done!
