From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-21.11] types.singleLineStr: strings that don't contain '\n'"
Date: Thu, 17 Feb 2022 15:05:48 +0000
Message-ID: <160474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160474
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#156073

This is a fairly significant change to the expectations on this interface, and it is causing me quite a bit of heartache. I think the original change is significant enough to warrant release notes and holding until 22.11.

cc @Julow , and @NixOS/security in case there is significant justification for this restriction.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160474
base-commit: aefc44db81a57498289488142b9e7fc116396945
