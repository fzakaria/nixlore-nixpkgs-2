From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imagemagick: 7.1.0-5 -> 7.1.0-6
Date: Thu, 09 Sep 2021 17:18:57 +0000
Message-ID: <136990.c916288392@nixpkgs.nixlore.dev>
In-Reply-To: <136990@nixpkgs.nixlore.dev>
References: <136990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136990#issuecomment-916288392
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I get it now. The https://github.com/NixOS/nixpkgs/commit/610232bc765c0ae340b6248bf89391d453a9f417 shows to be present on branches: `python-unstable (#135031) staging (#135031) staging-next `
And git agrees with that
```
git log origin/staging-next | grep 610232bc765c0ae340b6248bf89391d453a9f417 | head -n1
commit 610232bc765c0ae340b6248bf89391d453a9f417
```
But it's probably because b041b2e1b25a0ed55d0943030c9da1b5f68ab3c6 was merged and reverted in 610232bc765c0ae340b6248bf89391d453a9f417.

Long story short, this will have to go to staging after all.
