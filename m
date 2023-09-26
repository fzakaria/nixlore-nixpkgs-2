From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Tue, 26 Sep 2023 09:15:14 +0000
Message-ID: <256638.c1735147681@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1735147681
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura I found a work around for the encryption stuff, I can use `blkid` to get the device path, since bcachefs has a plain text super. I have a test branch in `bump-bcachefs-test` trying to figure out why cryptsetup isn't passing tests with the new `util-linux` I skipped the tests for now, but compile is taking a while.
