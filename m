From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Mon, 28 Jun 2021 15:33:53 +0000
Message-ID: <127736.rc659895542@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.62c1f338f41d@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.62c1f338f41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659895542
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -75,6 +79,7 @@ _multioutConfig() {
>          --localedir=${!outputLib}/share/locale \
>          $configureFlags"
>  
> +    echo $configureFlags

Is this a leftover from debugging?
