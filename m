From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: match stale ids by subtracting in jq
Date: Fri, 06 Oct 2023 09:17:26 +0000
Message-ID: <259259.r1661446996@nixpkgs.nixlore.dev>
In-Reply-To: <259259@nixpkgs.nixlore.dev>
References: <259259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259259#pullrequestreview-1661446996
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the diff is large, with `git show -w --word-diff-regex='[^[:space:]]'` it isn't that big, and I don't see how it solves #259256 in case the user has only one of the `override{Folder,Device}s` settings set.

Perhaps you could write a test that proves the issue?
