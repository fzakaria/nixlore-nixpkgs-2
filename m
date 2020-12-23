From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Wed, 23 Dec 2020 00:08:13 +0000
Message-ID: <107348.rc547566190@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547566190
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --replace "add_subdirectory(tests)" ""
> +  '';
> +
> +  cmakeFlags = [
> +    "-DWITH_GTKDOC=OFF"
> +    "-DWITH_HTML=OFF"
> +    "-DWITH_BINDINGS=OFF"
> +    "-DWITH_ZCHUNK=OFF"

@nima2007 Once you took a stab at zchunk, we might want to enable support in here :)
