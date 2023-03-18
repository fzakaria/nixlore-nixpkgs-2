From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sat, 18 Mar 2023 11:44:16 +0000
Message-ID: <221692.rc1141000243@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1141000243
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "thenaterhood";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "vAJyCamAI8N2InbMYvtzeuPSLkWT3+xA0yyS2Bp5alw=";
> +  };
> +
> +  strictDeps = false;
> +  doCheck = false;

Are those necessary?
