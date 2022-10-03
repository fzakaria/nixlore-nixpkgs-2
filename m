From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] treewide: update all dotnet lockfiles
Date: Mon, 03 Oct 2022 19:33:48 +0000
Message-ID: <194276.patch.13861970f4ae@nixpkgs.nixlore.dev>
In-Reply-To: <194276@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276/commits/13861970f4ae8d029d6609ece5c31200233d49f4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/galaxy-buds-client/deps.nix         |    3 +
 .../blockchains/btcpayserver/deps.nix         | 2281 +++--------------
 .../blockchains/nbxplorer/deps.nix            | 1272 ++-------
 .../blockchains/wasabibackend/default.nix     |    2 +
 .../blockchains/wasabibackend/deps.nix        |   14 +-
 .../science/logic/formula/nuget.nix           |   91 +-
 .../compilers/inklecate/default.nix           |    2 +-
 .../compilers/inklecate/deps-darwin.nix       |   31 -
 .../compilers/inklecate/deps-linux.nix        |   31 -
 pkgs/development/compilers/inklecate/deps.nix |   46 +
 .../dotnet-modules/boogie-deps.nix            |   46 +
 .../tools/misc/netcoredbg/default.nix         |    4 +
 .../tools/misc/netcoredbg/deps.nix            |   25 +
 pkgs/servers/nosql/eventstore/deps.nix        |    5 -
 pkgs/tools/games/opentracker/deps.nix         |   17 +-
 pkgs/tools/games/ps3-disc-dumper/deps.nix     |    5 +-
 pkgs/tools/games/scarab/deps.nix              |    5 +-
 17 files changed, 786 insertions(+), 3094 deletions(-)
 delete mode 100644 pkgs/development/compilers/inklecate/deps-darwin.nix
 delete mode 100644 pkgs/development/compilers/inklecate/deps-linux.nix
 create mode 100644 pkgs/development/compilers/inklecate/deps.nix

[nixlore: this patch is 264236 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/galaxy-buds-client/deps.nix b/pkgs/applications/audio/galaxy-buds-client/deps.nix
diff --git a/pkgs/applications/blockchains/btcpayserver/deps.nix b/pkgs/applications/blockchains/btcpayserver/deps.nix
diff --git a/pkgs/applications/blockchains/nbxplorer/deps.nix b/pkgs/applications/blockchains/nbxplorer/deps.nix
diff --git a/pkgs/applications/blockchains/wasabibackend/default.nix b/pkgs/applications/blockchains/wasabibackend/default.nix
diff --git a/pkgs/applications/blockchains/wasabibackend/deps.nix b/pkgs/applications/blockchains/wasabibackend/deps.nix
diff --git a/pkgs/applications/science/logic/formula/nuget.nix b/pkgs/applications/science/logic/formula/nuget.nix
diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
diff --git a/pkgs/development/compilers/inklecate/deps-darwin.nix b/pkgs/development/compilers/inklecate/deps-darwin.nix
diff --git a/pkgs/development/compilers/inklecate/deps-linux.nix b/pkgs/development/compilers/inklecate/deps-linux.nix
diff --git a/pkgs/development/compilers/inklecate/deps.nix b/pkgs/development/compilers/inklecate/deps.nix
diff --git a/pkgs/development/dotnet-modules/boogie-deps.nix b/pkgs/development/dotnet-modules/boogie-deps.nix
diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
diff --git a/pkgs/development/tools/misc/netcoredbg/deps.nix b/pkgs/development/tools/misc/netcoredbg/deps.nix
diff --git a/pkgs/servers/nosql/eventstore/deps.nix b/pkgs/servers/nosql/eventstore/deps.nix
diff --git a/pkgs/tools/games/opentracker/deps.nix b/pkgs/tools/games/opentracker/deps.nix
diff --git a/pkgs/tools/games/ps3-disc-dumper/deps.nix b/pkgs/tools/games/ps3-disc-dumper/deps.nix
diff --git a/pkgs/tools/games/scarab/deps.nix b/pkgs/tools/games/scarab/deps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/13861970f4ae8d029d6609ece5c31200233d49f4.patch
