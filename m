From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 21:56:51 +0000
Message-ID: <253531.c1710816646@nixpkgs.nixlore.dev>
In-Reply-To: <253531@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#issuecomment-1710816646
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great, and have you tested this on your Darwin machine?
> I mean, with the multiline python command we changed there.

I tested before I did the force-push. It still builds on aarch64-darwin with clang 16 and the tests enabled.
