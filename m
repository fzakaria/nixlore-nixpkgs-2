From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cxx: 0.6.3 -> 0.7.1
Date: Sat, 31 Oct 2020 17:24:54 +0000
Message-ID: <102248.rc515519119@nixpkgs.nixlore.dev>
In-Reply-To: <102248.rc515518146@nixpkgs.nixlore.dev>
References: <102248@nixpkgs.nixlore.dev> <102248.rc515518146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102248#discussion_r515519119
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
> @@ -1,24 +1,36 @@
> [...]
> +    rev = "${pname}-${version}";
> +    sha256 = "1lcaqc79n3d9sip7knddblba17sz18b0w7nlxmj3fz3lb3z9qd51";
>    };
> +
>    nativeBuildInputs = [ pkgconfig wafHook ];
> -  buildInputs = [ openssl doxygen boost sqlite python pythonPackages.sphinx];
> +
> +  buildInputs = [ openssl doxygen boost sqlite python3 python3Packages.sphinx ];

Moved to nativeBuildInputs (together with python3 and doxygen) in 50bf5d66741919888d9fb72a0c7b6633a9969629
