From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Fri, 06 Oct 2023 10:58:57 +0000
Message-ID: <251795.rc1348572689@nixpkgs.nixlore.dev>
In-Reply-To: <251795.rc1344333750@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.rc1344333750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1348572689
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vinegar/default.nix b/pkgs/games/vinegar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      hash = "sha256-FQ7ldW7cvAhHEcKLP5+IybGsRQdhM21/nTIoTKeU2Gs=";
> +    };
> +
> +    vendorHash = "sha256-eRgmyl3y/E9InYD0q3q1jFhWpLFFBowS8WleeLKGWjM=";
> +
> +    makeFlags = [
> +      "PREFIX=$(out)"
> +      "VERSION=${version}"

Thanks for the pointer.
Dropping `VERSION` from flags.
