From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [py]qtwebengine: meta.platforms; use in qutebrowser, calibre
Date: Tue, 26 Apr 2022 12:13:49 +0000
Message-ID: <170196.rc858639104@nixpkgs.nixlore.dev>
In-Reply-To: <170196.rc858581449@nixpkgs.nixlore.dev>
References: <170196@nixpkgs.nixlore.dev> <170196.rc858581449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170196#discussion_r858639104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -132,5 +132,6 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>      description = "Keyboard-focused browser with a minimal GUI";
>      license     = licenses.gpl3Plus;
>      maintainers = with maintainers; [ jagajaga rnhmjoj ebzzry dotlambda ];
> +    platforms   = backendPackage.meta.platforms;

[417f51d](https://github.com/NixOS/nixpkgs/pull/170196/commits/417f51d50edac2152733494bd87bc591728e8c43)
