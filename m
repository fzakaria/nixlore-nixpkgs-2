From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gci: init at 0.9.0
Date: Sun, 22 Jan 2023 20:01:10 +0000
Message-ID: <211808.rc1083535324@nixpkgs.nixlore.dev>
In-Reply-To: <211808.rc1083410913@nixpkgs.nixlore.dev>
References: <211808@nixpkgs.nixlore.dev> <211808.rc1083410913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211808#discussion_r1083535324
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gci/default.nix b/pkgs/development/tools/gci/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-dlt+i/pEP3RzW4JwndKTU7my2Nn7/2rLFlk8n1sFR60=";
> +
> +  meta = with lib; {
> +    description = "Controls golang package import order and makes it always deterministic";
> +    homepage = "https://github.com/daixiang0/gci";
> +    license = licenses.bsd3;

I wasnt sure I could / should define myself as maintainer because it was my first contribution. I'll push a fix.
