From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 04:54:31 +0000
Message-ID: <136107.rc762510575@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.20d1e8ec0ecc@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.20d1e8ec0ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh b/pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh
> @@ -0,0 +1,21 @@
> +preConfigurePhases+=" mesonShlibsToStaticPhase"
> +
> +mesonShlibsToStaticPhase() {
> +    runHook preMesonShlibsToStatic
> +	replaceMesonFunction() {

You are mixing tabs and spaces. I think nixpkgs is always formatted with spaces.
