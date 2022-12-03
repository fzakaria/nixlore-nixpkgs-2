From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-code-generator: init at 0.25.4
Date: Sat, 03 Dec 2022 18:24:58 +0000
Message-ID: <203926.rc1038817036@nixpkgs.nixlore.dev>
In-Reply-To: <203926.rc1038801906@nixpkgs.nixlore.dev>
References: <203926@nixpkgs.nixlore.dev> <203926.rc1038801906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203926#discussion_r1038817036
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/code-generator/default.nix b/pkgs/applications/networking/cluster/code-generator/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "kubernetes";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-GKF6DXvyZujInOZbV0ePUu71BEl1s/chNTN1PucdIYw=";
> +  };
> +
> +  vendorHash = "sha256-zjgTtGen6a8TPi/DrwheTS1VQ+hd+KI7UHoyMZ4W4+k=";
> +

I have only added `ldflags` when I want to do a `-X path/to/pkg.symbol=value`, is this required by default now? (and if so, why is it not the default when you leave `ldflags` unset)
