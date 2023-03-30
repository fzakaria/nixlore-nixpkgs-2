From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: init at 1.0.0-alpha.0
Date: Thu, 30 Mar 2023 04:51:32 +0000
Message-ID: <223521.c1489688576@nixpkgs.nixlore.dev>
In-Reply-To: <223521@nixpkgs.nixlore.dev>
References: <223521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223521#issuecomment-1489688576
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `importCargoLock.lockFile`, do I just manually copy the lockfile from the original repo or is there an automated/nix-way to generate it from github?

It may be possible to patch the lock file directly without using the methods in the prompt. Otherwise, importing custom Cargo locks is purely manual.
