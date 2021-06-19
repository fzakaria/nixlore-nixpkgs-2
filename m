From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security backports should be marked as such
Date: Sat, 19 Jun 2021 13:08:52 +0000
Message-ID: <127463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127463
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If a security fix gets backported by our new GH action, I'd expect the bot to add the [`1. severity: security`](https://github.com/NixOS/nixpkgs/labels/1.severity%3A%20security)-label to the backport PR automatically.

Currently this has to be done manually (see for instance https://github.com/NixOS/nixpkgs/pull/127131), but it would IMHO be a nice addition to let the backport-action do this.

**Notify maintainers**
@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127463
