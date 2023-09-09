From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.libpcap: init at 1.11.0b7
Date: Sat, 09 Sep 2023 17:57:27 +0000
Message-ID: <249532.rc1320618876@nixpkgs.nixlore.dev>
In-Reply-To: <249532.patch.f453cea72410@nixpkgs.nixlore.dev>
References: <249532@nixpkgs.nixlore.dev> <249532.patch.f453cea72410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249532#discussion_r1320618876
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpcap/default.nix b/pkgs/development/python-modules/libpcap/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      libpcap is a lightweight Python package, based on the ctypes library.
> +
> +      It is fully compliant implementation of the original C libpcap from 1.0.0 up to 1.9.0 API and the WinPcap’s 4.1.3 libpcap (1.0.0rel0b) API by implementing whole its functionality in a clean Python instead of C.
> +    '';
> +    homepage = "https://github.com/karpierz/libpcap/";
> +    license = licenses.bsd3;
> +    maintainers = [ teams.ororatech ];
> +  };

please mark darwin as broken since the tests are failing but the readme says they are supposed to work and add a changelog attribute
