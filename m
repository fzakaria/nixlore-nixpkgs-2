From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ropgadget: 6.5 -> 6.6
Date: Tue, 06 Jul 2021 15:24:46 +0000
Message-ID: <129411.rc664657890@nixpkgs.nixlore.dev>
In-Reply-To: <129411.patch.112d6127a098@nixpkgs.nixlore.dev>
References: <129411@nixpkgs.nixlore.dev> <129411.patch.112d6127a098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129411#discussion_r664657890
X-GitHub-Login: SuperSandro2000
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

You mean it needs to download them or what exactly prevents us from running the tests?
