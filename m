From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] github-runner: switch to `buildDotnetModule`
Date: Fri, 31 Mar 2023 22:03:49 +0000
Message-ID: <218455.c1492664214@nixpkgs.nixlore.dev>
In-Reply-To: <218455@nixpkgs.nixlore.dev>
References: <218455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218455#issuecomment-1492664214
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: This broke using Nix, as it added LD_LIBRARY_PATH to `/var/lib/github-runner/xxx/.env`. Removing it and restarting the github-runner fixes it.

@domenkozar can you please elaborate and share details? One of the goals of this PR was to fix using `nix`... which it did. Hint: before this PR it was broken.

I am interested in hearing about how/why we had opposite results.
