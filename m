From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 02:40:57 +0000
Message-ID: <92390.rc449957688@nixpkgs.nixlore.dev>
In-Reply-To: <92390.rc449950605@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.rc449950605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449957688
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "06gzq5iafc2jc7w765xrav1sdaqqsy76swyas941bryb07m8rmwq";
> +  };
> +
> +  fcft = fetchgit {
> +    url = "https://codeberg.org/dnkl/fcft.git";
> +    rev = "0.4.3";
> +    sha256 = "1r2k5726k6ps8ml2s1vqmpiggqxzq9pbzs7m0dsxk29mh8vg0psj";
> +  };

I didnt found anything else that uses these libraries. But sure can do
