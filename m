From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 05:06:16 +0000
Message-ID: <92390.rc449985491@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.d70ea548404b@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.d70ea548404b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449985491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcft/default.nix b/pkgs/development/libraries/fcft/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/fcft.git";
> +    rev = "${version}";
> +    sha256 = "1r2k5726k6ps8ml2s1vqmpiggqxzq9pbzs7m0dsxk29mh8vg0psj";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [ freetype fontconfig pixman ];

```suggestion
  buildInputs = [ freetype fontconfig pixman tllist ];
```
