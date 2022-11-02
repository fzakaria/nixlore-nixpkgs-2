From: "m9tdev" <m9tdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.9.2 -> 2.14.1
Date: Wed, 02 Nov 2022 11:08:27 +0000
Message-ID: <198849.c1300076735@nixpkgs.nixlore.dev>
In-Reply-To: <198849@nixpkgs.nixlore.dev>
References: <198849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198849#issuecomment-1300076735
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That explains it! I've removed the patch (which was needed for fixing the tests on go 1.19) and updated the pin from `buildGo117Module` to `buildGo118Module`. When in a new version of mockery the tests are fixed for go 1.19 (I've submitted a PR) then the pin can be removed completely.
