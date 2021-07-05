From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.14.1 -> 0.15.0
Date: Mon, 05 Jul 2021 16:05:08 +0000
Message-ID: <129191.c874214200@nixpkgs.nixlore.dev>
In-Reply-To: <129191@nixpkgs.nixlore.dev>
References: <129191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129191#issuecomment-874214200
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there are different opinions on formatting (readability, ordering, using `nixpkgs-fmt`, etc.) and what changes to include in a single PR. Usually it depends on the reviewer. If the reviewer don't like a change then I'm happy to revert it/update it/split it out.

I hope that someday there will be a "black-isort" thing which will take care about the formatting one time for all :wink: 

In the "Python packages" domain the agreement seems to be that putting inputs on their own line make it easier to perform reviews in the futures. Sure, the cost is that at one point this change has to be included.
