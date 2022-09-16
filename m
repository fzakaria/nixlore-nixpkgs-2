From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio: 2022.02.3+492 -> 2022.07.1.+554
Date: Fri, 16 Sep 2022 23:20:14 +0000
Message-ID: <185154.rc973501024@nixpkgs.nixlore.dev>
In-Reply-To: <185154.rc967044501@nixpkgs.nixlore.dev>
References: <185154@nixpkgs.nixlore.dev> <185154.rc967044501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185154#discussion_r973501024
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch b/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
> @@ -0,0 +1,29 @@
> +--- a/src/cpp/session/CMakeLists.txt
> ++++ b/src/cpp/session/CMakeLists.txt
> +@@ -45,8 +45,6 @@
> + 
> +    if(EXISTS "${RSTUDIO_TOOLS_ROOT}/quarto")
> +       set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_TOOLS_ROOT}/quarto")

So as you suggested, the pandoc patch and quarto patch is separated. Also the full quarto statement is removed. See commit https://github.com/NixOS/nixpkgs/pull/185154/commits/bb9fcc09880a1f70d0c23f24483b7baa9d8119ac.
