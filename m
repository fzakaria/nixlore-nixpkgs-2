From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.16.1 -> 1.16.2
Date: Sun, 01 Oct 2023 00:01:48 +0000
Message-ID: <258290.c1741886174@nixpkgs.nixlore.dev>
In-Reply-To: <258290@nixpkgs.nixlore.dev>
References: <258290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258290#issuecomment-1741886174
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog looks good, but:

Ofborg CI says

> **consul, consul.passthru.tests on aarch64-linux** — Unexpected error: command failed with exit code 1

https://logs.ofborg.org/?key=nixos/nixpkgs.258290&attempt_id=0191af75-e8bd-4ddf-b6b8-30af910d14ba

It worked in the 1.16.1 upgrade:

https://github.com/NixOS/nixpkgs/pull/248775/checks?check_run_id=15845713499
