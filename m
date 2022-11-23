From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Wed, 23 Nov 2022 23:07:27 +0000
Message-ID: <201345.c1325754324@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1325754324
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laalsaas I did it twice before. :sob:

`git rebase upstream/master` isn't always reliable, and the subsequent  `git push` would end the world.

`git rebase --onto upstream/master feature~n feature` would be safer.
