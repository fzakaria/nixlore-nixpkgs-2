From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: 3.9.4 -> 3.11.2
Date: Sun, 05 Jun 2022 07:24:50 +0000
Message-ID: <176287.c1146755985@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287#issuecomment-1146755985
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The tests don't pass: https://github.com/NixOS/nixpkgs/pull/176287/checks?check_run_id=6740652896
> 
> It's a race condition, probably because multiple tests are run in parallel. Someone should open an upstream issue. I'll do so in a few days if I find the time.

Build and test is fine for me. I don't have a good way to real-world test this right now, but maybe @flyfloh can give this a shot.
