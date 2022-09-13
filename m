From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Tue, 13 Sep 2022 23:28:56 +0000
Message-ID: <191129.rc970164176@nixpkgs.nixlore.dev>
In-Reply-To: <191129.patch.fd3364708931@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.patch.fd3364708931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970164176
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/napi-rs-cli/default.nix b/pkgs/development/tools/napi-rs-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +
> +    cp scripts/index.js "$out"

This is (probably?) a bad place to put this, but where should it go? `$out/share`?
