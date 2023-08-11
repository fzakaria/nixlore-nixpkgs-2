From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx: init at 0.24.2
Date: Fri, 11 Aug 2023 13:52:27 +0000
Message-ID: <197689.rc1291367915@nixpkgs.nixlore.dev>
In-Reply-To: <197689.patch.8d57673c295e@nixpkgs.nixlore.dev>
References: <197689@nixpkgs.nixlore.dev> <197689.patch.8d57673c295e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197689#discussion_r1291367915
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyclonedx/default.nix b/pkgs/tools/misc/cyclonedx/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  projectFile = "cyclonedx-cli.sln";
> +  nugetDeps = ./deps.nix; # File generated with `./update.sh`
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnetFlags = [ "-p:PublishTrimmed=false" ];
> +
> +  executables = [ "cyclonedx" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.

foo?
