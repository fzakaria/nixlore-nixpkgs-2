From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Tue, 09 Aug 2022 12:38:46 +0000
Message-ID: <173108.c1209328514@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1209328514
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will re-run this a few times to check it's consistent.

It wasn't consistent, and per "Accelerated graphics fail on phoc 0.20 (wlroots 0.15)" it sounds like this test is sensitive to phoc 0.17 (status quo) vs phoc 0.20 (upcoming: https://github.com/NixOS/nixpkgs/pull/183907).

In which case, I expect it's preferable to do the phoc 0.20 upgrade (with manual testing), then add this test.
