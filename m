From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emptty: init at 0.9.0
Date: Mon, 28 Nov 2022 00:15:30 +0000
Message-ID: <203179.rc1033037649@nixpkgs.nixlore.dev>
In-Reply-To: <203179.rc1033034593@nixpkgs.nixlore.dev>
References: <203179@nixpkgs.nixlore.dev> <203179.rc1033034593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203179#discussion_r1033037649
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/emptty/default.nix b/pkgs/applications/display-managers/emptty/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorHash = "sha256-tviPb05puHvBdDkSsRrBExUVxQy+DzmkjB+W9W2CG4M=";
> +
> +  meta = with lib; {
> +    description = "Dead simple CLI Display Manager on TTY";
> +    homepage = "https://github.com/tvrzna/emptty";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ urandom ];

is there any world where a linux dm functions correctly on darwin?
