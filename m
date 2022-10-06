From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 09:33:28 +0000
Message-ID: <189539.rc988811990@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988811990
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Flags to pass to all npm commands.
> +, npmFlagsArray ? [ ]
> +  # Flags to pass to `npm ci`.
> +, npmInstallFlagsArray ? [ ]
> +  # Flags to pass to `npm run ${npmBuildScript}`.
> +, npmBuildFlagsArray ? [ ]
> +  # Flags to pass to `npm pack`.
> +, npmPackFlagsArray ? [ ]

It's good to have this documented here as well. Please update the strings, even if this is double book-keeping for now. The general problem may be a worthwhile for the Nixpkgs architecture team (@infinisil) and Nix Documentation team (@domenkozar) to address.
