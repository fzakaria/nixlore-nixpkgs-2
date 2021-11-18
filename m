From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ropgadget: 6.5 -> 6.6
Date: Thu, 18 Nov 2021 23:22:43 +0000
Message-ID: <129411.rc752700289@nixpkgs.nixlore.dev>
In-Reply-To: <129411.rc664657890@nixpkgs.nixlore.dev>
References: <129411@nixpkgs.nixlore.dev> <129411.rc664657890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129411#discussion_r752700289
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ropgadget/default.nix b/pkgs/development/python-modules/ropgadget/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1i0gx0cwhxk6d8byvck17hh83szz3k6ndd118ha3q0r0msap0lz1";
> +  };
> +
> +  propagatedBuildInputs = [
> +    capstone
> +  ];
> +
> +  # Test suite is working with binaries

We would need the [test data](https://github.com/JonathanSalwan/ROPgadget/tree/master/test-suite-binaries). It looks like that it would be possible to get the tes running with some "bash magic".
