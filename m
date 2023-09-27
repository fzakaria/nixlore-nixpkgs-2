From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Wed, 27 Sep 2023 12:32:16 +0000
Message-ID: <225904.c1737301989@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1737301989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is easier said than done; [88b2797](https://github.com/NixOS/nixpkgs/commit/88b2797038045ef81fa9973195b2274902c59ec9) and [a4a03bb](https://github.com/NixOS/nixpkgs/commit/a4a03bb261829d49d0cc19b06d435ce371addd5a) are incompatible with 10.0.0.

But `patches` can also be set to an empty list when you `overridePythonAttrs` of a package...

What is the status of this package?  I might send a nixpkgs-review shortly.
