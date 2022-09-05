From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 2.17.3 -> 2.18.0
Date: Mon, 05 Sep 2022 11:35:25 +0000
Message-ID: <189841.c1236882865@nixpkgs.nixlore.dev>
In-Reply-To: <189841@nixpkgs.nixlore.dev>
References: <189841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189841#issuecomment-1236882865
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- re: Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
dart builds, but dart_stable was marked as broken for whatever reason?
- re: Tested basic functionality of all binary files (usually in ./result/bin/)
tested dart create, dart run
