From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Thu, 27 May 2021 08:31:37 +0000
Message-ID: <124506.rc640403750@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc640233126@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc640233126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r640403750
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/libyang.nix b/pkgs/servers/frr/libyang.nix
> @@ -0,0 +1,20 @@
> [...]
> +    repo = "libyang";
> +    rev = "v${version}";
> +    sha256 = "1f00j7jyszcz9zx41w3amm54sk6qq5m5lzkdkxg79pl1n1r69yr4";
> +  };
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ pcre ];
> +  cmakeFlags = [ "-DENABLE_LYD_PRIV=ON" "-DCMAKE_BUILD_TYPE:String=Release" ];
> +}

Just was not sure if it is worth to be a top-level entry.
