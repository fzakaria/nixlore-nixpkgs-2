From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.8.1 -> 3.8.2
Date: Sun, 15 Aug 2021 23:17:49 +0000
Message-ID: <134150.c899125356@nixpkgs.nixlore.dev>
In-Reply-To: <134150@nixpkgs.nixlore.dev>
References: <134150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134150#issuecomment-899125356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134150` at faf977b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pig
- spark

  2 packages failed to build:

- python38Packages.skein <https://gist.github.com/01ba0ec1c0d38a1d648358134625cc4d>
- python39Packages.skein <https://gist.github.com/76808c95a4bf42bc22600c258ea389dc>

  11 packages built successfully:

- cryptomator
- dbeaver
- exhibitor
- global-platform-pro
- java-language-server
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1
- maven (maven3)
- plantuml-server
- sourcetrail

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134150` at faf977b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- pig
- spark

  2 packages failed to build:

- python38Packages.skein <https://gist.github.com/e37ba667f16966c685e0735fc0497e9f>
- python39Packages.skein <https://gist.github.com/93b3806edc0433238fa2a29494c4336f>

  14 packages built successfully:

- cryptomator
- dbeaver
- exhibitor
- gephi
- global-platform-pro
- hadoop_3_0
- hadoop_3_1
- java-language-server
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1
- maven (maven3)
- plantuml-server
- sourcetrail

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
