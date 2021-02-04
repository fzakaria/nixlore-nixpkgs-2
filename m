From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pixelmatch: init at 0.2.2
Date: Thu, 04 Feb 2021 22:19:14 +0000
Message-ID: <111958.rc570582997@nixpkgs.nixlore.dev>
In-Reply-To: <111958.patch.84a1c29c5ca8@nixpkgs.nixlore.dev>
References: <111958@nixpkgs.nixlore.dev> <111958.patch.84a1c29c5ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111958#discussion_r570582997
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "https://github.com/whtsky/pixelmatch-py";
> +    rev = "v${version}";
> +    sha256 = "1lb80lz6pi014hf7a49fys1b3j89jz4i8ghpjk83fqp0sf25w2p9";
> +    fetchLFS = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

Let see if upstream is willing to move to  `poetry-core`.

https://github.com/whtsky/pixelmatch-py/pull/81
