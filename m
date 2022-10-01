From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: 1.25.0+k3s1 -> 1.25.2+k3s1
Date: Sat, 01 Oct 2022 23:27:53 +0000
Message-ID: <193376.r1127575492@nixpkgs.nixlore.dev>
In-Reply-To: <193376@nixpkgs.nixlore.dev>
References: <193376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193376#pullrequestreview-1127575492
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and test changes lgtm!

Thank you!

Per my comment above, I don't think the arm64 error is new, and I think it's something we should skip/ignore in the test on arm64 for now, until we can properly fix it.

I suspect we will want to come back and enable that kernel config option on arm64, but I think that should be handled separately from a version bump.

Reviewed-by: euank <euank@users.noreply.github.com>
