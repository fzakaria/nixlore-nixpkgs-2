From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic: module path example wrong
Date: Sat, 12 Sep 2020 00:39:39 +0000
Message-ID: <97821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97821
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

![Screenshot from 2020-09-12 02-35-49](https://user-images.githubusercontent.com/91113/92982946-c5e0a500-f4a0-11ea-93f4-9f0564082d28.png)

`["/var/lib/postgresql", "/home/user/backup"]` is not a valid nixlang list. the `,` has to be removed

**To Reproduce**
Steps to reproduce the behavior:

https://search.nixos.org/options?show=services.restic.backups.%3Cname%3E.paths&query=restic&from=0&size=30&sort=alpha_asc&channel=unstable#disabled

**Notify maintainers**
@jerith666

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97821
