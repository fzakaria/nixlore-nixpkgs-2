From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postman: fix and add libuuid as dependency
Date: Sat, 04 Jul 2020 19:19:59 +0000
Message-ID: <91933.r442626739@nixpkgs.nixlore.dev>
In-Reply-To: <91933@nixpkgs.nixlore.dev>
References: <91933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91933#pullrequestreview-442626739
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did not realize just how limited the suggestion interface is (I can't suggest edits on hunks not touched by the PR?)
Or maybe I'm just using it wrong :D

Anyway! Adding `at-spi2-core` (in addition to `libuuid`) to the arguments and `buildInputs` seems to get things running again.

Thank you!
