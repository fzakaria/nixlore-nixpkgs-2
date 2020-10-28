From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonnet-bundler: init at 0.4.0
Date: Wed, 28 Oct 2020 12:44:26 +0000
Message-ID: <101865.rc513411783@nixpkgs.nixlore.dev>
In-Reply-To: <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
References: <101865@nixpkgs.nixlore.dev> <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101865#discussion_r513411783
X-GitHub-Login: sikmir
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
> +  vendorSha256 = null;
> +
> +  doCheck = true;

`doCheck` is true by default:
https://github.com/NixOS/nixpkgs/blob/3d04e9a779a3ca28230e0e8f3c4310264960e979/pkgs/development/go-modules/generic/default.nix#L211
