From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Sun, 31 May 2020 11:34:32 +0000
Message-ID: <89245.rc432937692@nixpkgs.nixlore.dev>
In-Reply-To: <89245.rc432937612@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev> <89245.rc432937612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#discussion_r432937692
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -59,7 +59,12 @@ let
>          installPhase = if installPhase != null then installPhase else ''
>            runHook preInstall
>            mkdir -p $out
> -          find \( -name '*.agda' -or -name '*.agdai' -or -name '*.agda-lib' \) -exec cp -p --parents -t "$out" {} +
> +          find \( -name '*.agda' \

sure
