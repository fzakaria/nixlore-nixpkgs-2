From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Sun, 02 Jan 2022 19:00:43 +0000
Message-ID: <152387.c1003760083@nixpkgs.nixlore.dev>
In-Reply-To: <152387@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#issuecomment-1003760083
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at `buildDotnetModule` - using this would simplify lot of the stuff. Example of usage: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/blockchains/btcpayserver/default.nix

Using that would allow you to get rid of `runtimeIds`, `nugetSource`, `createDepsFile`, etc.

// cc @IvarWithoutBones
