From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 10:28:58 +0000
Message-ID: <91298.c648055098@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-648055098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Temporary?) workaround would be to do `checkType = "debug";`. Unfortunately, some Rust packages assume the `debug`-environment for tests. We should probably file an upstream issue though.

> I'm rather surprised the PR didn't centralize the construction of the build command to ensure that cargo test is run identically to cargo build (modulo checkType).

In case this was about my changes to `rustPlatform`: can you explain to me what you mean (and what you'd expect to have)? I'm afraid I don't really understand what you mean here, sorry!
