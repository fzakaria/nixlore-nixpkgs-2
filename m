From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emptty: init at 0.9.0
Date: Sun, 27 Nov 2022 23:59:16 +0000
Message-ID: <203179.rc1033034593@nixpkgs.nixlore.dev>
In-Reply-To: <203179.patch.d32346df9a42@nixpkgs.nixlore.dev>
References: <203179@nixpkgs.nixlore.dev> <203179.patch.d32346df9a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203179#discussion_r1033034593
X-GitHub-Login: SuperSandro2000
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

```suggestion
    maintainers = with maintainers; [ urandom ];
    # many undefined functions
    broken = stdenv.isDarwin;
```
