From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] submitting-changes.chapter.md: explain that purple arrows are manual
Date: Sun, 06 Mar 2022 02:55:25 +0000
Message-ID: <162960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for this diagram explains that the blue arrows are
automatic processes which happen every six hours.  There is no
explanation about how the purple arrows happen or how often.

As a new contributor to nixpkgs, I incorrectly assumed that the purple
arrows were also automatic processes (they aren't), which left me sort
of confused about what the whole scheme was accomplishing.

Recently I went through the github history to see how often these
events happen, and realized that the purple arrows are (a) triggered
manually by a nixpkgs project member and (b) happen much, much, much
less frequently than every six hours.

Now everything makes a lot more sense.  I suggest the wording change
in this commit, or something similar, to save future contributors the
same confusion that I experienced.

###### Motivation for this change

###### Things done

- Built on platform(s)
  - [x] x86_64-linux

~~I deleted the other checkbox items because this is a documentation-only change.  `cd doc; nix-shell` wants to rebuild 317 packages so I will let it run overnight and tick the box in the morning to confirm that I didn't make any markdown syntax errors.~~ rebuild finished.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162960
base-commit: b358735cd6c907d5b4a624c67e6b02701750d0bb
