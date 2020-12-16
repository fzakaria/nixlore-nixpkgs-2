From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 07:09:02 +0000
Message-ID: <105777.r553407157@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#pullrequestreview-553407157
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. nixosTests.kernel-latest is affected by this PR's changes and passes just fine.

The initrd compression time is not noticable on my system (Ryzen 3600), despite only using one core. (Which is weird, zstd should be using 6 on this system by default.)

There's one unrelated commit in the bunch but it's just a minor cleanup.

Base should be changed to staging; this doesn't need to go to staging-next.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
