From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Wed, 02 Jun 2021 00:30:14 +0000
Message-ID: <123287.rc643570675@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643105584@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643105584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643570675
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    chmod --recursive 777 openal/
> +    popd
> +
> +    # Generate manpages
> +    pushd $sourceRoot/doc/
> +    mkdir mantmp
> +    ruby docgen.rb mangen
> +    popd

Then the build process doesn't have the files, which it want.
