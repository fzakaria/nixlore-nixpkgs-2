From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk, jdk, jre, java missing cacert
Date: Wed, 11 Jan 2023 18:59:14 +0000
Message-ID: <210241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210241
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Only `jdk8`/`jre8` use `cacert` from nixpkgs. 
Just asking why this "future" was removed?
It would be nice just to overlay `cacert` and java will use my "new" certs, now it is a bit complicated. 

Removed at: https://github.com/NixOS/nixpkgs/commit/5a53b98248d76ad2ec5a6457f208af8890e308f6

### Notify maintainers
@NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210241
