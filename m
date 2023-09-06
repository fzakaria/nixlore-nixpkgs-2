From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: 4.5.0 -> 4.6.0
Date: Wed, 06 Sep 2023 12:07:35 +0000
Message-ID: <250955.c1708223534@nixpkgs.nixlore.dev>
In-Reply-To: <250955@nixpkgs.nixlore.dev>
References: <250955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250955#issuecomment-1708223534
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brought back the `--deselect=tests/test_po.py::TPOTFILESIN::test_missing` bit, should fix the [build failure](https://logs.ofborg.org/?key=nixos/nixpkgs.250955&attempt_id=665abbc5-7791-4102-8fe6-da8dc9b5513f) on `x86_64-linux`.
