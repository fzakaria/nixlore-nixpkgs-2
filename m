From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Wed, 15 Jun 2022 17:17:58 +0000
Message-ID: <177021.rc898231415@nixpkgs.nixlore.dev>
In-Reply-To: <177021.rc898066117@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.rc898066117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r898231415
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/disable-quarto.patch b/pkgs/applications/editors/rstudio/disable-quarto.patch
> @@ -0,0 +1,22 @@
> +--- a/CMakeGlobals.txt

Your right; its a bit of over engineering
