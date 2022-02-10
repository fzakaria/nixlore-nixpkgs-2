From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Thu, 10 Feb 2022 10:32:26 +0000
Message-ID: <155108.c1034753251@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1034753251
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't familiar with the `sed` "s|||" syntax (not even described in the info manual) and the `escapeRegex` function. They are indeed super useful to increase readability.

Yep, they're both pretty neat. :) The `sed` syntax is actually even more general - you can use any character as a delimiter for the `s` command, so I usually pick one that isn't in the regex.
