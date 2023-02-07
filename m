From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Tue, 07 Feb 2023 12:19:33 +0000
Message-ID: <212282.rc1098586293@nixpkgs.nixlore.dev>
In-Reply-To: <212282.patch.b6bec17eb9b8@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.patch.b6bec17eb9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1098586293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModule/tester.nix b/pkgs/build-support/testers/hasPkgConfigModule/tester.nix
> @@ -0,0 +1,47 @@
> [...]
> +  } ''
> +    echo "checking pkg-config module $moduleName in $buildInputs"
> +    set +e
> +    version="$(pkg-config --modversion $moduleName)"
> +    r=$?
> +    set -e
> +    if [[ $r = 0 ]]; then
> +      echo "✅ pkg-config module $moduleName exists and has version $version"

First time I see some unicode in setup tooks and I am surprised that no one complained yet.
