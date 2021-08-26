From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: init at 2021-08-26-c6c31aa
Date: Thu, 26 Aug 2021 01:29:39 +0000
Message-ID: <135723.rc696220667@nixpkgs.nixlore.dev>
In-Reply-To: <135723.patch.9120445fd738@nixpkgs.nixlore.dev>
References: <135723@nixpkgs.nixlore.dev> <135723.patch.9120445fd738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135723#discussion_r696220667
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uxn/default.nix b/pkgs/misc/uxn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = pname;
> +    rev = "c6c31aa81546ac2348efd4031e3130ca22e9d9a0";
> +    sha256 = "0r3qpx4cwbd9plp4y0yk14ys3impm31d47sa93d4n7vr4j7p7aim";
> +  };
> +
> +  buildInputs = [ SDL2 ];
> +
> +  buildPhase = ''

it does not look very elegant to do everything manually. maybe they could add a make file for build and install?

if this is the only way to get it working, it is fine
