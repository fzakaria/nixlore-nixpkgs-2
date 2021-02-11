From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Thu, 11 Feb 2021 23:17:26 +0000
Message-ID: <112695.c777859292@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-777859292
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would building without gi, on cross and adding it to `buildInputs` work?

Yep, it works. I closed this because I was kind of reluctant to keep inputs conditional on cross compilation after you mentioned that they removed the error for cross builds, but I can re-open this and submit the fix.

Then hopefully after #88222 is complete we can remove the `isCross` conditional.
