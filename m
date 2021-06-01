From: "slightknack" <slightknack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Tue, 01 Jun 2021 12:18:48 +0000
Message-ID: <119054.c852078323@nixpkgs.nixlore.dev>
In-Reply-To: <119054@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#issuecomment-852078323
X-GitHub-Login: slightknack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @slightknack @SuperSandro2000 Updated. Now it produces a binary that works in `./result/bin/passerine`.

It's important to note that this binary (i.e. `passerine`) is the bare-bones compiler core, and not the CLI/package manager. In other words, '`aspen` is to `passerine` as `cargo` is to `rustc`.' It's fine if we package the core, but I would prefer we prioritize packaging the CLI/package manager, [`aspen`](https://github.com/vrtbl/aspen). Should we open another issue for this? Thanks again for your help with this! 😄
