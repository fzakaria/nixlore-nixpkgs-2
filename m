From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: add
Date: Sat, 25 Jul 2020 07:12:17 +0000
Message-ID: <89206.rc460375679@nixpkgs.nixlore.dev>
In-Reply-To: <89206.rc460374694@nixpkgs.nixlore.dev>
References: <89206@nixpkgs.nixlore.dev> <89206.rc460374694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89206#discussion_r460375679
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_p11/default.nix b/pkgs/os-specific/linux/pam_p11/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ pam openssl libp11 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/OpenSC/pam_p11";
> +    description = "Authentication with PKCS#11 modules";
> +    license = licenses.lgpl21;

Changed
