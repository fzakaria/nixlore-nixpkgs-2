From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: 0.21.0 -> 0.35.2
Date: Sun, 03 Apr 2022 10:06:53 +0000
Message-ID: <166965.c1086828183@nixpkgs.nixlore.dev>
In-Reply-To: <166965@nixpkgs.nixlore.dev>
References: <166965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166965#issuecomment-1086828183
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you change the platform to only linux ?

Done, although I will check what's wrong, I'd like to have the derivation for Mac OS as well. I would not block this PR because of that though.

> Could you mark those tests to be skipped ?

Done, and I have done the same with the patch that I had removing a test, and removed the patch that was removing the test itself. Thanks for the pointers! 🙌 

> Also the ci fails on linux with the following

I cannot reproduce this and I wonder why. Do you know how can I reproduce this locally, or get more information from the CI run? I would like to go further into this.

> oh and last but not least, thanks a lot for the PR!

:)
