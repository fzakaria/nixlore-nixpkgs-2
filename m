From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Sun, 17 Jul 2022 08:56:53 +0000
Message-ID: <169493.rc922799134@nixpkgs.nixlore.dev>
In-Reply-To: <169493.rc922769314@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev> <169493.rc922769314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#discussion_r922799134
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -95,6 +95,11 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    url = "https://github.com/bottlesdevs/Bottles.git";

Sorry, forget to push
