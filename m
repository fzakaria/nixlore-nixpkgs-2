From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra,ghidra-bin: update to 10.3
Date: Sun, 21 May 2023 14:45:27 +0000
Message-ID: <232882.rc1199779741@nixpkgs.nixlore.dev>
In-Reply-To: <232882.patch.4143506bbbff@nixpkgs.nixlore.dev>
References: <232882@nixpkgs.nixlore.dev> <232882.patch.4143506bbbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232882#discussion_r1199779741
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -24,12 +24,12 @@ let
> [...]
> -  versiondate = "20230208";
> +  version = "10.3";
> +  versiondate = "20230510";
>  
>    src = fetchzip {
>      url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${version}_build/ghidra_${version}_PUBLIC_${versiondate}.zip";
> -    hash = "sha256-0uDLS+fnUqLw+oqoR/Vs56vhzNmA54k0WBvhvDmlGKs=";
> +    sha256 = "sha256-uFyTMWhj3yMVIPxEwkLtTqpJUi2S8A2GFjjY3rNTC2c=";

why the rename in sha256?
