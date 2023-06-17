From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-11
Date: Sat, 17 Jun 2023 21:13:03 +0000
Message-ID: <237233.c1595862255@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233#issuecomment-1595862255
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight: `gst_all_1.gst-plugins-rs` regressed on `aarch64-*` ([linux link](https://hydra.nixos.org/build/224296657)). Maybe rustc or llvm update; I don't know.

Ugh, more test failures. Probably easiest to just add raptorq to the list to disable on aarch64 for now on it. I'm computer-less until Tuesday so it would be ideal if someone else can do that to at least unblock it for now

I'll investigate further and open an upstream issue when I'm back at my computer

Thanks for the ping!
