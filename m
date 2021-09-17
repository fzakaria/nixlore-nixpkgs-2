From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Popups are broken in Jetbrains applications
Date: Fri, 17 Sep 2021 18:06:49 +0000
Message-ID: <138310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138310
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently all the IDE popups are broken in unstable, here is the relevant JB ticket: https://youtrack.jetbrains.com/issue/IDEA-277041

Seems like something is wrong with JCEF in current jetbrains-jdk version.

I'll try to bump it and check if it helps.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138310
