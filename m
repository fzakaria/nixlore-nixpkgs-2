From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:48:00 +0000
Message-ID: <165355.c1075859434@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075859434
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is that you can't tell if there are bugs in unauditable random sources because they can provide output that is statistically random but in reality are not actually secure. There is also a continued effort to introduce intentionally malicious random number generators and that can be done in such a way that only the attacker is aware.

I don't trust these sources and already set `random.trust_cpu=off` and I really don't like an option like this where I have to recompile the kernel to change the setting.
