From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{8,11,17},openjfx{11,17,19}: bumps
Date: Fri, 03 Feb 2023 20:13:59 +0000
Message-ID: <214285.c1416354471@nixpkgs.nixlore.dev>
In-Reply-To: <214285@nixpkgs.nixlore.dev>
References: <214285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214285#issuecomment-1416354471
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine from quick testing (I locally rebased this branch from `master` just to not have to compile `staging`), so opening this PR to review:

```
~/Projects/nixpkgs bump-openjdk-test
❯ nix build .#legacyPackages.x86_64-linux.{openjdk8,openjdk11,openjdk17,openjdk19,openjfx11,openjfx17,javaPackages.openjfx19}

~/Projects/nixpkgs bump-openjdk-test 26m 4s
❯ ./result/bin/java -version
openjdk version "11.0.18" 2023-01-17
OpenJDK Runtime Environment (build 11.0.18+0-adhoc..source)
OpenJDK 64-Bit Server VM (build 11.0.18+0-adhoc..source, mixed mode)

~/Projects/nixpkgs bump-openjdk-test
❯ ./result-1/bin/java -version
openjdk version "17.0.6" 2023-01-17
OpenJDK Runtime Environment (build 17.0.6+10-nixos)
OpenJDK 64-Bit Server VM (build 17.0.6+10-nixos, mixed mode, sharing)

~/Projects/nixpkgs bump-openjdk-test
❯ ./result-2/bin/java -version
openjdk version "19.0.2" 2023-01-17
OpenJDK Runtime Environment (build 19.0.2+7-nixos)
OpenJDK 64-Bit Server VM (build 19.0.2+7-nixos, mixed mode, sharing)

~/Projects/nixpkgs bump-openjdk-test
❯ ./result-3/bin/java -version
openjdk version "1.8.0_362"
OpenJDK Runtime Environment (build 1.8.0_362-ga)
OpenJDK 64-Bit Server VM (build 25.362-bga, mixed mode)
````
