From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.20.5 -> 1.20.6
Date: Mon, 18 Apr 2022 13:57:54 +0000
Message-ID: <168740.c1101428958@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740#issuecomment-1101428958
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin looks T2 to me https://doc.rust-lang.org/1.59.0/rustc/platform-support.html

I think for deno there are quite a few modern m1 Mac users so ideally we fix it but worst case we mark it broken. The priority is to get this merged before the 22.05 release is cut.

I have an x86-64 macOS VM but not an aarch64 one. I might spin up a VM on a cloud platform to test it. I think hetzner had aarch64 ones?
