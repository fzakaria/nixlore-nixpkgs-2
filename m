From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Wed, 01 Mar 2023 10:00:34 +0000
Message-ID: <217249.c1449753234@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#issuecomment-1449753234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in replying. I think you've been bitten by another unrelated regression in staging, which might be very unstable sometimes (that's what we use the staging-next stabilization cycles for).

In these cases, it's probably easiest to *test* your changes by cherry-picking these commits on top of master (pushed to a separate branch, but still keep the PR open as-is), and once you're happy with the results, merge this PR.
