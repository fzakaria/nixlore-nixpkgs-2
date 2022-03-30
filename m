From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Wed, 30 Mar 2022 20:14:35 +0000
Message-ID: <160267.c1083581097@nixpkgs.nixlore.dev>
In-Reply-To: <160267@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#issuecomment-1083581097
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a regression in cross-compilation, since inline references are not spliced. So I get this at the end of the build log: /nix/store/52gqxqg43c49jm0x20ymq0myfcqp6h83-stdenv-linux/setup: line 105: /nix/store/vb37q4ia3i7y5c60g21rasxrdlyjsfdj-jdupes-aarch64-unknown-linux-gnu-1.20.2/bin/jdupes: cannot execute binary file: Exec format error
