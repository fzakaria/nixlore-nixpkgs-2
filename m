From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: fix build on darwin, set meta.mainProgram
Date: Thu, 10 Nov 2022 23:05:44 +0000
Message-ID: <200574.c1311020136@nixpkgs.nixlore.dev>
In-Reply-To: <200574@nixpkgs.nixlore.dev>
References: <200574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200574#issuecomment-1311020136
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not strictly necessary to have a timeout. It's just a way to ensure awareness of performance issues and regressions. E.g., if a commit makes things suddenly take 10 times longer than before, then it will fail in CI. But since we will see any real issues in our CI, I will add a way to disable the timeouts for the next release.
