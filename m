From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Tue, 29 Sep 2020 05:34:00 +0000
Message-ID: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg labels merge conflicts when people push to their branch, but it
doesn't relabel PRs when there are updates to master. This would do
that.

The reason to have good merge conflict labeling is then you can search
and filter PRs. GitHub does not provide this feature itself,
unfortunately.

I do not know how technically and/or economically efficient this
action is.

I looked over the code for the action, it seems legit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99064
base-commit: 5cf596c9f0a5f2906ecc90468411419e171789b2
