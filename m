From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't `doInstallCheck` on darwin by default
Date: Sun, 24 Jul 2022 13:44:51 +0000
Message-ID: <181744.c1193321534@nixpkgs.nixlore.dev>
In-Reply-To: <181744@nixpkgs.nixlore.dev>
References: <181744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181744#issuecomment-1193321534
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any Darwin systems but this SGTM so I'll give it a +1.
The tests can already be annoying on Linux (some are / used to be a bit flaky, quite a few fail due to the build sandbox, even on Linux they take a bit long, and I don't think we're gaining much by running them - IIRC they never catched a regression since I started maintaining Git and there were a few packaging issues in the past that they didn't catch either (IIRC)).
So disabling them shouldn't be a biggie, I think.

> And when I'm talking slow, I mean, I can lose a workday to them. And this is something that makes me want to stop reviewing staging on darwin.

I'd say this is a good enough reason to disable them :) Manual reviews/testing/etc. is much more important IMO (the tests are more relevant for upstream - we'd need integration/packaging tests).
