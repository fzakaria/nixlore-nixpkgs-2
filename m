From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:29:40 +0000
Message-ID: <189539.rc962189208@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962185157@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962185157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962189208
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,80 @@
> [...]
> +    echo "Executing npmSetupHook"
> +
> +    runHook preConfigure
> +
> +    echo "Configuring npm"
> +
> +    export HOME=$TMPDIR
> +    export npm_config_nodedir="@nodeSrc@"

It is a variable that is used internally, that naming must be used.
