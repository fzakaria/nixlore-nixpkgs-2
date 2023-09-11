From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vg: init at 2.0.0
Date: Mon, 11 Sep 2023 11:48:21 +0000
Message-ID: <254437.rc1321421559@nixpkgs.nixlore.dev>
In-Reply-To: <254437.rc1320916358@nixpkgs.nixlore.dev>
References: <254437@nixpkgs.nixlore.dev> <254437.rc1320916358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254437#discussion_r1321421559
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vg/default.nix b/pkgs/development/python-modules/vg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "vg";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-ZNUAfkhjmsxD8cH0fR8Htjs+/F/3R9xfe1XgRyndids=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    setuptools

Yes, we can use `substituteInPlace` in `postPatch`.
