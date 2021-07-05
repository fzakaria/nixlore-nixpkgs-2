From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python2Packages.certifi: init at 2019.11.28
Date: Mon, 05 Jul 2021 23:50:53 +0000
Message-ID: <129374.c874371865@nixpkgs.nixlore.dev>
In-Reply-To: <129374@nixpkgs.nixlore.dev>
References: <129374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129374#issuecomment-874371865
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129374` at 0f37f894 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- natron
- ocropus
- rainbowstream

  4 packages failed to build:

- dd-agent <https://gist.github.com/a51adee70a074c750304877a79cd3413>
- jvmci8 <https://gist.github.com/7982c79f517c5d8d7a3bf469ce28a62b>
- nixops <https://gist.github.com/0e732e28191a615a9e07ca1803c70b2d>
- tsung <https://gist.github.com/55337a25b0992179865f969d7262c680>

  10 packages built successfully:

- bitbucket-cli
- buttersink
- cloudmonkey
- datadog-agent
- euca2ools
- fmbt
- git-fast-export
- mercurial_4
- mx
- zabbix-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129374` at 0f37f894 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- natron
- ocropus
- rainbowstream

  3 packages failed to build:

- graalvm8 <https://gist.github.com/4d74180a066b2afa8ca3c4ad135cd313>
- jvmci8 <https://gist.github.com/612286831eb6cab7c737afac5ff20565>
- opae <https://gist.github.com/8c9e6f8040079b5dce2b4bfe929a50ef>

  13 packages built successfully:

- bitbucket-cli
- buttersink
- cloudmonkey
- datadog-agent
- dd-agent
- euca2ools
- fmbt
- git-fast-export
- mercurial_4
- mx
- nixops
- tsung
- zabbix-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
