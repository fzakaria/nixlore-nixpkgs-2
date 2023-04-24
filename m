From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Mon, 24 Apr 2023 20:59:14 +0000
Message-ID: <227666.c1520817211@nixpkgs.nixlore.dev>
In-Reply-To: <227666@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#issuecomment-1520817211
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit sorry I respond late!

> Interesting approach, I've bumped into this before. Does the Android repo XML have a way to tell us when the packages expire?
- As far as I know, there's no way to know when the links in the google servers expire, that's why I put a random number, two years.  Some of the packages are very old, but I tried to solve the problem related to the ones that disappear very fast, like the `emulator` ones.

> And, just to be clear, the two year limit is for packages that have _disappeared_ altogether, correct?
- Yes, they _disappeared_ from the XML files.

Just for your information, I'm not pushing this strategy to be merged, I spent time on it because it's a real problem to solve, and I enjoyed coding it.
