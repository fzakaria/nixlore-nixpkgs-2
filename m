From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport action triggered when 8.has: port to stable tag is added
Date: Fri, 04 Nov 2022 20:31:18 +0000
Message-ID: <199556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199556
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened in https://github.com/NixOS/nixpkgs/pull/175128#issuecomment-1304059786

![Screenshot from 2022-11-04 21-28-22](https://user-images.githubusercontent.com/91113/200068383-f21719d4-6b35-4750-b416-37e09bbb33e8.png)

The documentation says:

>When the backport pull request is merged and you have the necessary privileges you can also replace the label 9.needs: port to stable with 8.has: port to stable on the original pull request. 

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes

It does not make sense to create a backport PR **AFTER** the backport pr is merged!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199556
