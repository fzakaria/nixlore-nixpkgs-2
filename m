From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: add some key reverse dependencies to `passthru.tests`
Date: Sun, 28 Jan 2024 11:26:55 +0000
Message-ID: <230368.r1847496183@nixpkgs.nixlore.dev>
In-Reply-To: <230368@nixpkgs.nixlore.dev>
References: <230368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230368#pullrequestreview-1847496183
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure why maintainers didn't get pinged by ofborg -- a bit late to the party but LGTM, these pretty much are the packages we'd want to test.

(note to self: pahole and linux will also get rebuilt through nixosTests.bpf as it needs pahole to build linux, and needs linux to start the test VM)

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
