From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.5.2 -> 1.5.3
Date: Thu, 15 Jul 2021 23:04:18 +0000
Message-ID: <130311.c881064108@nixpkgs.nixlore.dev>
In-Reply-To: <130311@nixpkgs.nixlore.dev>
References: <130311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130311#issuecomment-881064108
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firecracker` is broken on aarch64 right now, the hash wasn't updated with the last bump. Fixed in #130320, but not relevant here, this PR didn't cause the failure.
