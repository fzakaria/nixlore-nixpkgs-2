From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Thu, 25 May 2023 15:30:58 +0000
Message-ID: <233821.c1563109836@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1563109836
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so *that* is interesting. I have disabled all the restrictions on the github-runner unit, and it doesn't affect the behavior at all: The process still crashes. Since I'm running github-runner in an fhs user env, next I'm going to test whether flyctl survives being launched in one (which should also allow for much faster iteration times, if it fails there).
