From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 11:48:29 +0000
Message-ID: <176565.rc891117892@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc891071341@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc891071341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r891117892
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      rev = "297eab9e5e2c9cc4f41201b68821593a5cf9a725";
> +      sha256 = "1hl2qn7402ia03kjkblj4q4wfypxkil99sivsyk2vrnwwpdp4nzx";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      install gmqcc $out/bin
> +    '';

I've added the hooks back again now, and I've set permissions as requested.
