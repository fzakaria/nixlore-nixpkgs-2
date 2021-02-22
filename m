From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 18:45:10 +0000
Message-ID: <108354.rc580500158@nixpkgs.nixlore.dev>
In-Reply-To: <108354.rc579899445@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.rc579899445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r580500158
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0qf5nkfkfjl2ylkrnw7kzax71y85gkr8i24glyp9rflyzmpj6giy";
> +  };
> +  nativeBuildInputs = [ autoconf automake libtool ];
> +
> +  preConfigure = ''
> +    ./bootstrap.sh
> +  '';

Yes. Thanks for the suggestion!
