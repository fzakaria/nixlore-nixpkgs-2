From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-play: init at 0.5.0
Date: Mon, 01 Mar 2021 09:42:47 +0000
Message-ID: <114713.rc584568715@nixpkgs.nixlore.dev>
In-Reply-To: <114713.patch.a01cffac1836@nixpkgs.nixlore.dev>
References: <114713@nixpkgs.nixlore.dev> <114713.patch.a01cffac1836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114713#discussion_r584568715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-play/default.nix b/pkgs/development/tools/rust/cargo-play/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "01r00akfmvpzp924yqqybd9s0pwiwxy8vklsg4m9ypzljc3nlv02";
> +  };
> +
> +  cargoSha256 = "0fvsdyivq5991ka6avh12aqdkjx0myk61kmzlr19p2vlfpg70q07";
> +
> +  doCheck = false;

Please add a comment why you disabled tests.
