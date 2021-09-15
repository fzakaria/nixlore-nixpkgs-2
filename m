From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 15 Sep 2021 16:54:42 +0000
Message-ID: <137939.rc709373734@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r755373277@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r755373277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r709373734
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.76.nix b/pkgs/development/libraries/boost/1.76.nix
> @@ -0,0 +1,14 @@
> [...]
> +  src = fetchurl {
> +    urls = [
> +      "mirror://sourceforge/boost/boost_1_76_0.tar.bz2"
> +      "https://dl.bintray.com/boostorg/release/1.76.0/source/boost_1_76_0.tar.bz2"
> +    ];
> +    # SHA256 from http://www.boost.org/users/history/version_1_76_0.html
> +    sha256 = "0hcc661savk32hx65997p0ss1awj6ala4cmz4w7lbi42x6k7nfgh";
> +  };

Is this new boost release required?

If yes, please do it in another commit prior to the mongo changes; if not, please split it in another PR.
