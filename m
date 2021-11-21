From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: remove extra pkgs
Date: Sun, 21 Nov 2021 17:06:04 +0000
Message-ID: <146789.c974855914@nixpkgs.nixlore.dev>
In-Reply-To: <146789@nixpkgs.nixlore.dev>
References: <146789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146789#issuecomment-974855914
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the `cpuTime` stat is too noisy to be useful.

If you look at the GC stats and operation counts, you can see that this change is insignificant.
Such changes only affect "hot" code, and even then the impact is usually minimal.

This change does not solve a problem and does not clean up tech debt; merely obfuscates git blame history, so I don't think this experiment is more than that.
