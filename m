From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testVersion: automatically detect package
Date: Sun, 11 Sep 2022 11:50:00 +0000
Message-ID: <190577.c1242947559@nixpkgs.nixlore.dev>
In-Reply-To: <190577@nixpkgs.nixlore.dev>
References: <190577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190577#issuecomment-1242947559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the ambition that it should be simple to specify a test, but by removing the need for `inherit finalPackage`, you move the complexity from the package, where it can be easily understood, into the interface, where it is magical.

This is why I brought up module style composition, as a different kind of interface that better supports the kind of logic you want.

> The architecture should enable us to write readable, elegant and short code and not limit us in that goal.

Decent goals that need to be balanced by the same goals at the other side of the interface.
