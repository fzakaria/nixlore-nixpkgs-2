From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizarra: init at 1.7.3
Date: Thu, 08 Sep 2022 10:55:49 +0000
Message-ID: <190190.rc965810512@nixpkgs.nixlore.dev>
In-Reply-To: <190190.rc965591681@nixpkgs.nixlore.dev>
References: <190190@nixpkgs.nixlore.dev> <190190.rc965591681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190190#discussion_r965810512
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pizarra/default.nix b/pkgs/applications/graphics/pizarra/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      - Ellipse
> +      - Line
> +      - Text
> +      - Grids
> +    '';
> +    homepage = "https://pizarra.categulario.tk/en/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ ];

I have added myself to the `maintainers/maintainer-list.nix`.
I hope that's the recommended way.
