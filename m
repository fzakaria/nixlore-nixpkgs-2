From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Thu, 16 Sep 2021 06:37:33 +0000
Message-ID: <137939.rc709820114@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc709373734@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc709373734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r709820114
X-GitHub-Login: kfiz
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

Yes this is necessary as it is explicitly stated as requirement in downloaded archive. I've separated this update into a separate commit.
