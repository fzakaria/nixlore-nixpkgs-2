From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] libbpf 0.7.0 -> 0.8.1, bpftrace: 0.14.1 -> 0.15.0
Date: Tue, 27 Sep 2022 01:56:09 +0000
Message-ID: <193118.c1258864536@nixpkgs.nixlore.dev>
In-Reply-To: <193118@nixpkgs.nixlore.dev>
References: <193118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193118#issuecomment-1258864536
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for giving this a look! My understanding of the backports policy is that it has to be a commit that exists on `master` (so a bespoke commit with just those lines wouldn't be allowed). Sounds like we could get away with just the libbpf version bump commit, then, but I don't see anything wrong (or contradicting policy) with backporting the whole PR.
