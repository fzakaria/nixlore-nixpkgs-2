From: "steamwalker" <steamwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krill: init at 0.9.4
Date: Tue, 28 Dec 2021 19:30:32 +0000
Message-ID: <152487.rc776045777@nixpkgs.nixlore.dev>
In-Reply-To: <152487.rc776029113@nixpkgs.nixlore.dev>
References: <152487@nixpkgs.nixlore.dev> <152487.rc776029113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152487#discussion_r776045777
X-GitHub-Login: steamwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256:1w5s4vmr126k5lnxsv3hfxx1yz2c1gp3hmwfz5jn4lar78r5kidy";
> +  };
> +
> +  cargoSha256 = "sha256:0ksh68giq3yd8k7vynxdl13ccysl6i5ag2nz9nknbnrvpv201c88";
> +
> + buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];

Thanks :). I have redone the indentation and removed one space EOL. Was that what you meant with the formatting?

I've also renamed the maintainer commit and changed the typo in lib.optional.
