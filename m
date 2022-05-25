From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Wed, 25 May 2022 21:08:48 +0000
Message-ID: <170927.rc882117344@nixpkgs.nixlore.dev>
In-Reply-To: <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r882117344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/0.4.nix b/pkgs/development/libraries/libdwarf/0.4.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ zlib ];
> +
> +  outputs = [ "lib" "bin" "dev" "out" ];
> +
> +  meta = {
> +    homepage = "https://github.com/davea42/libdwarf-code";
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.lgpl21Plus;

Missing maintainer
