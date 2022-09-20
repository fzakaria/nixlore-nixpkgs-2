From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Tue, 20 Sep 2022 09:44:47 +0000
Message-ID: <186697.rc975127343@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc975108489@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc975108489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r975127343
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/fix-deno-path.patch b/pkgs/development/libraries/quarto/fix-deno-path.patch
> @@ -0,0 +1,17 @@
> +--- a/bin/quarto
> ++++ b/bin/quarto
> +@@ -80,7 +80,7 @@ else
> +   QUARTO_TARGET=${SCRIPT_PATH}/quarto.js
> +   export QUARTO_BIN_PATH=$SCRIPT_PATH
> + 
> +-  QUARTO_IMPORT_ARGMAP=--importmap=$SCRIPT_PATH/vendor/import_map.json
> ++  QUARTO_IMPORT_ARGMAP=--importmap=$SCRIPT_PATH/import_map.json

The structure is related to the original structure of the installation archive. Why do you want to change it?
