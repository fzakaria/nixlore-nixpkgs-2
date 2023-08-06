From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Sun, 06 Aug 2023 21:26:53 +0000
Message-ID: <244757.rc1285263968@nixpkgs.nixlore.dev>
In-Reply-To: <244757.rc1277941510@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.rc1277941510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1285263968
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, automake
> +, intltool
> +, libtool
> +, pkg-config
> +, gtk2
> +}:
> +
> +stdenv.mkDerivation rec {

Sure that's totally fine. I am mostly putting forward what I had been recommended to do elsewhere. I am still learning what is acceptable style differences/opinions here with nix. I apologize if this came across as authoritative in any way.
