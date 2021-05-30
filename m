From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libiio fails to build
Date: Sun, 30 May 2021 10:30:50 +0000
Message-ID: <124948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124948
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`libiio` fails to build on master/release-21.05. The build failure (`libxml2` is not found anymore by cmake) appeared with the update of `libxml2`  from 2.9.10 to 2.9.12.

Addressing https://github.com/NixOS/nixpkgs/issues/122042

CC @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124948
