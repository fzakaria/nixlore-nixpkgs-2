From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Tue, 26 Sep 2023 17:01:23 +0000
Message-ID: <257229.rc1337534244@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336464578@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336464578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1337534244
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1558,6 +1547,7 @@ genericBuild() {
>              configurePhase ${preBuildPhases[*]:-} buildPhase checkPhase \
>              ${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase \
>              ${preDistPhases[*]:-} distPhase ${postPhases[*]:-}";
> +        echo "phases: $phases" | tr -s ' '

Sorry, thanks for re-opening.
