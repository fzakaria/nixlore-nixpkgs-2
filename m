From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mutable-users: Check no uid is reused
Date: Fri, 20 May 2022 09:18:55 +0000
Message-ID: <151010.c1132674892@nixpkgs.nixlore.dev>
In-Reply-To: <151010@nixpkgs.nixlore.dev>
References: <151010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151010#issuecomment-1132674892
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about more or less just merging this? If the tests pass it shouldn't do much harm and could easily be reverted any time. It may in theory catch some issues that could be introduced in the future though.
