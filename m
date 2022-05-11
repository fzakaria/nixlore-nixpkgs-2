From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Hydra updates 3
Date: Wed, 11 May 2022 20:50:29 +0000
Message-ID: <172378.c1124282913@nixpkgs.nixlore.dev>
In-Reply-To: <172378@nixpkgs.nixlore.dev>
References: <172378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172378#issuecomment-1124282913
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into removing multi-versioning from the nixos test, but it doesn't seem to be in the way much and I'm not sure where to start, so I'll leave that up to you :).

Too bad the build of UUID4-Tiny is broken on aarch64 (https://logs.nix.ci/?key=nixos/nixpkgs.172378&attempt_id=1669bcf6-7b5e-4c57-864d-a2e5569ce24d). Not sure if hydra works/builds on aarch64, but it was building ok before: https://hydra.nixos.org/build/168901053.

Will report upstream as well, maybe they want to fix that by using a different package that _does_ build on aarch64.
