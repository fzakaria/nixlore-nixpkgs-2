From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 16 Jan 2024 20:38:44 +0000
Message-ID: <190129.c1894476765@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1894476765
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER sorry, where did you see the build failure? do we need another:
> 
> @ofborg build dotnet8Packages.vmr

I saw it in a build before your newer changes @corngood, however it seems in the newest builds there were a few errors as well on aarch64-linux and x86_64-darwin:
the [aarch64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.190129&attempt_id=df87e778-5d68-4d87-af02-c9a4ab7afb58) (https://logs.ofborg.org/?key=nixos/nixpkgs.190129&attempt_id=df87e778-5d68-4d87-af02-c9a4ab7afb58) seems to be a build timeout so perhaps it was just some intermittence;
however the [x86_64-darwin](https://logs.ofborg.org/?key=nixos/nixpkgs.190129&attempt_id=3bcab94d-4a00-4fbd-af55-80286d7a6e39) (https://logs.ofborg.org/?key=nixos/nixpkgs.190129&attempt_id=3bcab94d-4a00-4fbd-af55-80286d7a6e39) one had actual errors which might need acting upon.
