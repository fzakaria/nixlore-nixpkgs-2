From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: limit parallelism to 4 cores to be improve stability, formatting
Date: Sun, 02 Jul 2023 22:49:35 +0000
Message-ID: <241184.c1616916491@nixpkgs.nixlore.dev>
In-Reply-To: <241184@nixpkgs.nixlore.dev>
References: <241184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241184#issuecomment-1616916491
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can reproduce test failures on a 24 thread machines running the build with `--cores 96`. additionally to the database-not-ready errors we also see tests aborting failed background updates, so something is very likely up. :/
