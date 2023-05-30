From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Tue, 30 May 2023 19:59:33 +0000
Message-ID: <210067.c1569010234@nixpkgs.nixlore.dev>
In-Reply-To: <210067@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#issuecomment-1569010234
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just made [this PR](https://github.com/devholic/nixpkgs/pull/1/files) that merges the patches and builds on both aarch64-darwin and x86_64-linux.

Have never used flutter (was just tinkering this morning), so I'd appreciate if someone can confirm that it *works* (not just builds), but `./result/bin/flutter --version` seems to work on both machines.

Note to self: learn how to use `nixpkgs-review`.
