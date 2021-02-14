From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 14 Feb 2021 05:59:21 +0000
Message-ID: <113054.c778732482@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-778732482
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking we could do this as soon as 1.16 is released as it alerts to the status of `go_1_14` and will encourage people to fix their packages but still lets them build for now via the `insecure` settings and we can remove `go_1_14` in few weeks.

A couple of the pinned packages look non-trivial to fix.
