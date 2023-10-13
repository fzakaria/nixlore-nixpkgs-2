From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl: init at 4.5.0
Date: Fri, 13 Oct 2023 22:02:18 +0000
Message-ID: <260388.rc1358904732@nixpkgs.nixlore.dev>
In-Reply-To: <260388.patch.a93abc5f418c@nixpkgs.nixlore.dev>
References: <260388@nixpkgs.nixlore.dev> <260388.patch.a93abc5f418c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260388#discussion_r1358904732
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsl/package.nix b/pkgs/by-name/ws/wsl/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "wsl";
> +    rev = "v${version}";
> +    hash = "sha256-2vDLpqNEQCiWCu7M5ciek2mN/tVaJFzIGCVOFvwOc80=";
> +  };
> +
> +  vendorHash = "sha256-b46aLbJ4CWC5OrNwMUncNf1oEfNtKQTIC8jEWptkc5k=";
> +
> +  ldflags = [ "-s" "-w" ];

Any particular reason for disabling linker warnings?
