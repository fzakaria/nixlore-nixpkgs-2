From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add python packages for fake-useragent, scrapy-fake-useragent, scrapy-deltafetch, scrapy-splash
Date: Wed, 10 Jun 2020 17:11:26 +0000
Message-ID: <90071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90071
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add several scrapy-related packages

###### Things done
- Add fake-useragent
- Add scrapy packages
  - Add scrapy-fake-useragent
  - Add scrapy-deltafetch
  - Add scrapy-splash

___

All of the above scrapy packages currently fail to compile on master with `python38Packages`, due to `testfixtures` failing to compile with such.

Everything seems to compile fine using `python37Packages` / `python3Packages`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90071
base-commit: 7602241fbd4e1336638399a9c63c97a43c3e22ca
