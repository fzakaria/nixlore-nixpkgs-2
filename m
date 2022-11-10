From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] udp2raw: init at 20200818.0
Date: Thu, 10 Nov 2022 03:00:41 +0000
Message-ID: <200430.rc1018607342@nixpkgs.nixlore.dev>
In-Reply-To: <200430.r1174996628@nixpkgs.nixlore.dev>
References: <200430@nixpkgs.nixlore.dev> <200430.r1174996628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200430#discussion_r1018607342
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wangyu-";
> +    repo = "udp2raw";
> +    rev = "20200818.0";
> +    sha256 = "1pq6k5dwlv85g3fwizsq45fkgs8mg1ix4andnxrp4z2ibmycwi2f";
> +  };
> +
> +  nativeBuildInputs = [ glibc.static ];

Maybe it is possible without `.static`?
