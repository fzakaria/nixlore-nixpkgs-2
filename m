From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 12:03:32 +0000
Message-ID: <148535.c986016518@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-986016518
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think buildInputs should have priority over glibc's own header in our cc-wrapper, so we would be safe unless someone adds glibc to buildInputs.

Fair enough. Pushing this patch then and removing draft here, let's see how this goes :)
