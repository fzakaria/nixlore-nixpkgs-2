From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Fri, 20 May 2022 13:22:31 +0000
Message-ID: <170927.rc878139177@nixpkgs.nixlore.dev>
In-Reply-To: <170927.rc877965480@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.rc877965480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r878139177
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/0.4.nix b/pkgs/development/libraries/libdwarf/0.4.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.prevanders.net/libdwarf-${version}.tar.xz";
> +    # Upstream displays this hash broken into four parts:
> +    sha512 = "30e5c6c1fc95aa28a014007a45199160"
> +          + "e1d9ba870b196d6f98e6dd21a349e9bb"
> +          + "31bba1bd6817f8ef9a89303bed056218"
> +          + "2a7d46fcbb36aedded76c2f1e0052e1e";

Updated
