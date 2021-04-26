From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.6.3 -> 3.8.1
Date: Mon, 26 Apr 2021 12:22:11 +0000
Message-ID: <120723.c826791671@nixpkgs.nixlore.dev>
In-Reply-To: <120723@nixpkgs.nixlore.dev>
References: <120723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120723#issuecomment-826791671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120723` at 31ae9e36 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- pig
- python38Packages.skein
- python39Packages.skein
- spark

  3 packages failed to build:

- hadoop_3_0 <https://gist.github.com/62a39f543b1946153341b7d26b8a59b0>
- hadoop_3_1 <https://gist.github.com/16007d64b095601105ac1ce9b6db85bc>
- plantuml-server <https://gist.github.com/89e48dd381239edef720b0942d91fc6a>

  11 packages built successfully:

- cryptomator
- dbeaver
- exhibitor
- gephi
- global-platform-pro
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1
- maven (maven3)
- soapui
- sourcetrail

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120723` at 31ae9e36 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- pig
- python38Packages.skein
- python39Packages.skein
- spark

  1 package failed to build:

- plantuml-server <https://gist.github.com/bd0825efd9fc047d73c1b923ae8728e7>

  10 packages built successfully:

- cryptomator
- dbeaver
- exhibitor
- global-platform-pro
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1
- maven (maven3)
- soapui
- sourcetrail

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
