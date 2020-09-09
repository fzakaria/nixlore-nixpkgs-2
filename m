From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Wed, 09 Sep 2020 11:48:39 +0000
Message-ID: <94680.c689509673@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-689509673
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the cmocka tests are not working, I might remove them. I haven't seen the issue though, so I'd like feedback on what is going wrong at your side. The 'PROGRAM ABORT' is shown for me as well, but it does not fail the tests (and seems to be correct anyhow).

FYI: This update does not include the radamsa mutator, because it has been changed to a 'custom mutator'. I have not yet looked into enabling those.
