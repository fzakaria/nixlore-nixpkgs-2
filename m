From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Thu, 20 Apr 2023 09:32:53 +0000
Message-ID: <227125.c1516018357@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1516018357
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @natsukium !

- [x] added myself as a maintaner
- [x] renamed plugin to `sdkman-for-fish`
- [x] fixed plugin and registered it in fishPlugin
- [x] run `nix-build lib/tests/maintainers.nix` and `nix-build -A fishPlugins.sdkman-for-fish`

As for running SDKMAN! in NixOS, that most probably won't be a problem as SDKMAN! is all shell scripts (no binaries).
