From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fntsample: init at 5.4
Date: Thu, 21 Oct 2021 19:52:38 +0000
Message-ID: <136798.rc734000423@nixpkgs.nixlore.dev>
In-Reply-To: <136798.patch.1c831e5e45e3@nixpkgs.nixlore.dev>
References: <136798@nixpkgs.nixlore.dev> <136798.patch.1c831e5e45e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136798#discussion_r734000423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fntsample/default.nix b/pkgs/tools/text/fntsample/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "release/${version}";
> +    sha256 = "0pcqqdriv6hq64zrqd9vhdd9p2vhimjnajcxdz10qnqgrkmm751v";
> +  };
> +
> +  blocks = fetchurl {
> +    url = "https://www.unicode.org/Public/13.0.0/ucd/Blocks.txt";
> +    sha256 = "17y1sr17jvjpgvmv15dc9kfazabkrpga3mw8yl99q6ngkxm2pa41";
> +  };

Please move that into a let in.
