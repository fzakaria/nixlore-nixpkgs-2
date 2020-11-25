From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast: init at 0.17.5
Date: Wed, 25 Nov 2020 00:55:56 +0000
Message-ID: <103203.rc530039530@nixpkgs.nixlore.dev>
In-Reply-To: <103203.rc528858611@nixpkgs.nixlore.dev>
References: <103203@nixpkgs.nixlore.dev> <103203.rc528858611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103203#discussion_r530039530
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/podcast/default.nix b/pkgs/tools/networking/podcast/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1g1a6yw0zxyc6vjlbycvwnm501b5hz1xkz2lnadscvmlhnld0cc2";
> +  };
> +
> +  cargoSha256 = "0h97j6g988xjm0b2yv2cpzdcwzs1srznpl7h7ibqps8pbblfi5rs";
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

I've submitted a pull request upstream: https://github.com/njaremko/podcast/pull/17
