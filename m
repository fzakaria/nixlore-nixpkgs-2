From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aoc-cli: init at 0.11.0
Date: Sat, 03 Dec 2022 00:47:33 +0000
Message-ID: <204187.rc1038651196@nixpkgs.nixlore.dev>
In-Reply-To: <204187.rc1038649389@nixpkgs.nixlore.dev>
References: <204187@nixpkgs.nixlore.dev> <204187.rc1038649389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204187#discussion_r1038651196
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aoc-cli/default.nix b/pkgs/tools/misc/aoc-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-aDbW//DmJiQO0/RJ1JnxAm4ImsfO6TYajmlO43CruWo=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

Fixed it, let me know if that works. Is there a command to build it for darwin on my linux system to test?
