From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast: init at 0.17.5
Date: Thu, 26 Nov 2020 02:03:19 +0000
Message-ID: <103203.rc530731871@nixpkgs.nixlore.dev>
In-Reply-To: <103203.rc528858611@nixpkgs.nixlore.dev>
References: <103203@nixpkgs.nixlore.dev> <103203.rc528858611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103203#discussion_r530731871
X-GitHub-Login: SuperSandro2000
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

There weren't to many changes so this is fine. You could also fetch it as a patch.
