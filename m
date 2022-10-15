From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: use ofborg-eval context for pending status
Date: Sat, 15 Oct 2022 15:41:52 +0000
Message-ID: <195984.c1279769579@nixpkgs.nixlore.dev>
In-Reply-To: <195984@nixpkgs.nixlore.dev>
References: <195984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195984#issuecomment-1279769579
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small problem I did not anticipate: ofborg is so fast that there's a race condition where the "Waiting for OfBorg" message is written *after* it starts. Not too bad since it will be overwritten again soon, but still annoying.
