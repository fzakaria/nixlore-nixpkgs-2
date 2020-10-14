From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stale bot: tune up a little
Date: Wed, 14 Oct 2020 01:01:57 +0000
Message-ID: <100460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100460
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

180 days is quite a large threshold to indicate that an issue or PR is stale
As the authors of the stalebot put it:

> To some, a robot trying to close stale issues may seem inhospitable or offensive to contributors. But the alternative is to disrespect them by setting false expectations and implicitly ignoring their work. This app makes it explicit: if work is not progressing, then it's stale. A comment is all it takes to keep the conversation alive.

So what is stale? A conversation where nobody is interacting for 60 or 90 days, probably anyone would agree it's _is_ stale.

Let's remember: un-staleing just needs a comment.

###### Motivation for this change

https://github.com/probot/stale#is-closing-stale-issues-really-a-good-idea

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100460
base-commit: e3635b99fb31b4a82a05e23572416e8503d42b16
