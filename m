From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Sun, 04 Sep 2022 12:40:15 +0000
Message-ID: <188202.c1236331660@nixpkgs.nixlore.dev>
In-Reply-To: <188202@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#issuecomment-1236331660
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They don't need to pass all but we should disable the 3 tests in total that fail on other platforms.

We shouldn't be disabling tests just because they fail.  We should be investigating them, and then either disabling them if they're Nix-specific, or reporting them upstream if they are not.  As these failures are for architectures I don't use, I can't do that, but that's fine, because these tests are not run by default at the moment anyway.  (For test failures that happen on hardware I do have access to, I [have done the upstream work](https://gitlab.gnome.org/GNOME/glib/-/merge_requests/2866).)
