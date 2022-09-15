From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio: 2022.02.3+492 -> 2022.07.1.+554
Date: Thu, 15 Sep 2022 10:35:26 +0000
Message-ID: <185154.rc971821015@nixpkgs.nixlore.dev>
In-Reply-To: <185154.rc967042599@nixpkgs.nixlore.dev>
References: <185154@nixpkgs.nixlore.dev> <185154.rc967042599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185154#discussion_r971821015
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch b/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
> @@ -0,0 +1,29 @@
> [...]
> + 
> + endif()
> +@@ -66,15 +64,7 @@
> + 
> + # validate our dependencies exist
> + foreach(VAR RSTUDIO_DEPENDENCIES_DICTIONARIES_DIR
> +-            RSTUDIO_DEPENDENCIES_MATHJAX_DIR
> +-            RSTUDIO_DEPENDENCIES_PANDOC_DIR

Ok, can you reflect that in the patch filename so noone thinks it's by accident?
