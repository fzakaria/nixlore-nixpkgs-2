From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE won't build on i686
Date: Wed, 12 Oct 2022 19:28:08 +0000
Message-ID: <195710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195710
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try building KDE on i686 machine.

### Build log
[Build log is availible on Hydra](https://hydra.nixos.org/build/194574376)
### Additional context
I've been struggling with building KDE for a few recent NixOS versions. I've managed to get it running recently and made 2 MRs that fix it: #192903 and #192907. The first one was merged, while the other one wasn't.

Creating this as an issue to add as a 22.11 blocker to hopefully get KDE running on i686 in 22.11. Whether it is really a blocker and whether #192907 should be merged is up to the dev team to decide of course.

### Notify maintainers

@NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195710
