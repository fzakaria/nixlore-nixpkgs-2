From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: always use shared library from dotnet-sdk
Date: Wed, 24 May 2023 13:27:08 +0000
Message-ID: <233675.rc1204137956@nixpkgs.nixlore.dev>
In-Reply-To: <233675.rc1203977747@nixpkgs.nixlore.dev>
References: <233675@nixpkgs.nixlore.dev> <233675.rc1203977747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233675#discussion_r1204137956
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix

Thank you for the help. If anyone wants to regenerate the dependencies for roslyn in the future, set nugetDeps to be ./deps.nix temporarily, run the script and revert nugetDeps to ./extended-deps.nix
