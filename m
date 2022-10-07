From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 07:42:29 +0000
Message-ID: <189539.rc989791005@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc971346147@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc971346147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r989791005
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
> @@ -0,0 +1,26 @@
> +# shellcheck shell=bash
> +
> +npmBuildHook() {
> +    echo "Executing npmBuildHook"
> +
> +    if [ -z "${npmBuildScript-}" ]; then

@winterqt you marked this as resolved but it doesn't look like it's fixed or addressed.
