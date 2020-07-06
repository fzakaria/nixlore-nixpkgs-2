From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 03:49:03 +0000
Message-ID: <92390.rc449970141@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.be489bc04f01@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.be489bc04f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449970141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tllist/default.nix b/pkgs/development/libraries/tllist/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/tllist.git";
> +    rev = "${version}";
> +    sha256 = "0xifbbfg1kn281jybdc6ns5kzz0daha4hf47bd0yc0wcmvcfbgmp";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig meson ninja

Why is pkg-config needed when there are no deps?
