From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Mon, 28 Mar 2022 20:00:29 +0000
Message-ID: <162222.c1081080691@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#issuecomment-1081080691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment was I think pointed at you notifying basically all Nixpkgs maintainers for review on this PR which generates a lot of noise

Oh, now I get it.

We no longer have the Github action (`/rebase staging`) which took care of changing the base branch in a silent way. I think that the `git rebase --onto`-approach would avoid the notification but for me this failed one too many times. Guess it's time to use that again.
