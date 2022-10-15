From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sat, 15 Oct 2022 23:13:52 +0000
Message-ID: <194578.c1279849087@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1279849087
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-ndi non-compat tracking issue: https://github.com/Palakis/obs-ndi/issues/745

Upstream is broken against v28 until they finalize a fix.

Bleeding edge packagers like Alpine-edge, Arch, and RPMFusion seem to have rolled forward without it. It's also got users in practice--see activity on the issue above for an idea.

Assuming we don't plan to wait for it, flag as broken until they have a new release and consider user impact as a factor in merge timing relative to 22.11.
