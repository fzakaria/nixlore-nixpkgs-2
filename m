From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Fri, 06 Oct 2023 14:19:01 +0000
Message-ID: <251795.rc1348786100@nixpkgs.nixlore.dev>
In-Reply-To: <251795.patch.5ec7f8e04bf5@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.patch.5ec7f8e04bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1348786100
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vinegar/default.nix b/pkgs/games/vinegar/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    vendorHash = "sha256-eRgmyl3y/E9InYD0q3q1jFhWpLFFBowS8WleeLKGWjM=";
> +
> +    makeFlags = [
> +      "PREFIX=$(out)"
> +    ];
> +
> +    buildPhase = ''

These shouldn't be necessary.
