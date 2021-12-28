From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Tue, 28 Dec 2021 21:29:46 +0000
Message-ID: <152387.c1002288864@nixpkgs.nixlore.dev>
In-Reply-To: <152387@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#issuecomment-1002288864
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch. After inspiration from [pkgs/build-support/build-dotnet-module/default.nix](https://github.com/NixOS/nixpkgs/blob/eaeea6e9337b93d2acb7c2aa27e3f4617408375a/pkgs/build-support/build-dotnet-module/default.nix#L120) made a simpler script to create `deps.nix`. Added it at `github-runner.passthru.createDepsFile`. Have also recreated `deps.nix` with new script.

Run it with `$(nix-build -A github-runner.passthru.createDepsFile)/bin/create-deps-file`, the you can copy result file into github-runner folder.
