From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwuify: init at 0.2.1
Date: Fri, 26 Mar 2021 08:50:20 +0000
Message-ID: <117659.rc602108525@nixpkgs.nixlore.dev>
In-Reply-To: <117659.patch.b287d4d591f9@nixpkgs.nixlore.dev>
References: <117659@nixpkgs.nixlore.dev> <117659.patch.b287d4d591f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117659#discussion_r602108525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwuify/default.nix b/pkgs/tools/misc/uwuify/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "Daniel-Liu-c0deb0t";
> +    repo = "uwu";
> +    rev = "v${version}";
> +    sha256 = "sha256-tPmLqgrWi7wDoMjMrxodKp4S0ICwV9Kp7Pa151rHho0=";
> +  };
> +
> +  cargoSha256 = "sha256-HUP6OEvoGJ/BtAl+yuGzqEp1bsxfGAh0UJtXz9/ZiK8=";
> +  buildInputs = [ libiconv ];

libicons is probably darwin only.
