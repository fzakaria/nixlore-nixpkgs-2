From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd coredump zstd, enable elfutils support for stack traces in coredump
Date: Tue, 23 Nov 2021 18:38:22 +0000
Message-ID: <146573.c976994837@nixpkgs.nixlore.dev>
In-Reply-To: <146573@nixpkgs.nixlore.dev>
References: <146573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146573#issuecomment-976994837
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi did this end up in `systemd-stable`, and if not, could you poke upstream to cherry-pick it there?
> 
> We usually don't add non-NixOS-specific patches, but wait for patches to trickle into `systemd-stable`.

Aha! Yeah, two patches I was concerned about are already in `nixpkgs/master`:
- https://github.com/systemd/systemd-stable/commit/765c366274db3ff841da237769f2b20a4ec3a045 (since 249.3)
- https://github.com/systemd/systemd-stable/commit/60630b5e812ce103e9625bcc87778165374a455e (since 249.5)
