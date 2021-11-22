From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd coredump zstd, enable elfutils support for stack traces in coredump
Date: Mon, 22 Nov 2021 17:47:30 +0000
Message-ID: <146573.c975771662@nixpkgs.nixlore.dev>
In-Reply-To: <146573@nixpkgs.nixlore.dev>
References: <146573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146573#issuecomment-975771662
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi did this end up in `systemd-stable`, and if not, could you poke upstream to cherry-pick it there?

We usually don't add non-NixOS-specific patches, but wait for patches to trickle into `systemd-stable`.
