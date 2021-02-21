From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Sun, 21 Feb 2021 15:17:31 +0000
Message-ID: <90065.c782874087@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-782874087
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, I would add a `subtest` to the test `latestKernel.hardened`. Even if it is a simple check again `/proc/config.gz` and maybe make sure the `ss` command fails (which should rely on `INET_DIAG`)
