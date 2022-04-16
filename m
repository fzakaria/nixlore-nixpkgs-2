From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: 1.1.0 -> 1.2.0
Date: Sat, 16 Apr 2022 21:30:42 +0000
Message-ID: <168607.rc851672923@nixpkgs.nixlore.dev>
In-Reply-To: <168607.rc850362288@nixpkgs.nixlore.dev>
References: <168607@nixpkgs.nixlore.dev> <168607.rc850362288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168607#discussion_r851672923
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnmp-pysmi/default.nix b/pkgs/development/python-modules/pysnmp-pysmi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ply
> +    requests
> +  ];
> +
> +  # Circular dependency

Thanks, updated.
