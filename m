From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonnet-bundler: init at 0.4.0
Date: Tue, 27 Oct 2020 18:40:44 +0000
Message-ID: <101865.rc512940131@nixpkgs.nixlore.dev>
In-Reply-To: <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
References: <101865@nixpkgs.nixlore.dev> <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101865#discussion_r512940131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jsonnet-bundler/default.nix b/pkgs/development/tools/jsonnet-bundler/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "jsonnet-bundler";
> +    rev = "v${version}";
> +    sha256 = "0pk6nf8r0wy7lnsnzyjd3vgq4b2kb3zl0xxn01ahpaqgmwpzajlk";
> +  };
> +
> +  vendorSha256 = "1h1d32zi1pfb7spprsacxg8ygrigswqqngrc8gsdzn1xbldphl5g";
> +
> +  doCheck = false;

Can you add a comment why checks are disabled?
