From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.22.2 -> 1.24.0
Date: Tue, 26 Apr 2022 00:44:10 +0000
Message-ID: <169896.c1109176871@nixpkgs.nixlore.dev>
In-Reply-To: <169896@nixpkgs.nixlore.dev>
References: <169896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169896#issuecomment-1109176871
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, Tailscale adopts new Go toolchains right away, so unless the Go toolchain team's willing to backport 1.18, I think this'd be a case of waiting for 22.xx, or blending the unstable tailscale package into your 21.11 install (which is what I do, fwiw).
