From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utahfs: init at 1.0
Date: Fri, 19 Jun 2020 13:18:32 +0000
Message-ID: <91060.rc442835308@nixpkgs.nixlore.dev>
In-Reply-To: <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
References: <91060@nixpkgs.nixlore.dev> <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91060#discussion_r442835308
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/utahfs/default.nix b/pkgs/applications/networking/utahfs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cloudflare/utahfs";
> +    description =
> +      "Encrypted storage system that provides a user-friendly FUSE drive backed by cloud storage";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.snglth ];

Nit: I see `with maintainers; [ snglth ];` used more frequently, but no big deal.
