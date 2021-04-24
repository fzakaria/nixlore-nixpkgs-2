From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Sat, 24 Apr 2021 20:26:39 +0000
Message-ID: <120071.c826149024@nixpkgs.nixlore.dev>
In-Reply-To: <120071@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#issuecomment-826149024
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this upgrade includes a fix for CVE-2021-20288 too. :+1: 

I ran the 3 tests, and they are passing for me. Also confirmed that bumping `memorySize` is necessary, at least for `ceph-single-node.nix` on x86_64. In the past I remember seeing occasional OOMs within the VM when running tests with minor changes, so bumping the `memorySize` seems like a good idea regardless.
