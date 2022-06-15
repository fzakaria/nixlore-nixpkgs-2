From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Wed, 15 Jun 2022 14:36:51 +0000
Message-ID: <177021.rc898066117@nixpkgs.nixlore.dev>
In-Reply-To: <177021.patch.c758d73537a0@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.patch.c758d73537a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r898066117
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/disable-quarto.patch b/pkgs/applications/editors/rstudio/disable-quarto.patch
> @@ -0,0 +1,22 @@
> +--- a/CMakeGlobals.txt

I don't think we need this patch: can't we just pass QUARTO_ENABLED = FALSE to cmakeFlags?
