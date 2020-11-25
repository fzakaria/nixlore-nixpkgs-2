From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast: init at 0.17.5
Date: Wed, 25 Nov 2020 01:14:30 +0000
Message-ID: <103203.rc530045078@nixpkgs.nixlore.dev>
In-Reply-To: <103203.rc528858611@nixpkgs.nixlore.dev>
References: <103203@nixpkgs.nixlore.dev> <103203.rc528858611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103203#discussion_r530045078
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

Hmm. Since that change was not yet included in a release, I would need to change the package version to an untagged commit: https://github.com/njaremko/podcast/commit/ecf96f79c765e36ca86f24dbdcc4a217914479eb

Would you recommend leaving the patch for now, or maybe waiting for the next release to merge? It looks like the last release was [July 19th](https://github.com/njaremko/podcast/releases/tag/0.17.5).
