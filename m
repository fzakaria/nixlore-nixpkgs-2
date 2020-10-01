From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: handbrake cli broken on x86_64-darwin
Date: Thu, 01 Oct 2020 19:17:19 +0000
Message-ID: <99317.c702344241@nixpkgs.nixlore.dev>
In-Reply-To: <99317@nixpkgs.nixlore.dev>
References: <99317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99317#issuecomment-702344241
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, `numactl` should be solved by that merge.

There is basically a bottleneck of volume that can be processed by the merge throughput.
