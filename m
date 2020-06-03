From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Wed, 03 Jun 2020 08:42:51 +0000
Message-ID: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The cron jobs will sometimes fail because not enough memory is available. Enough memory _would_ be available if the php.ini for nextcloud's fpm pool were used, so use it.

###### Things done

- [x] Deployed a nextcloud using this and checked that the cronjob now succeeds where it used to fail
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89392
base-commit: e47dd4caad2836ea5bf2bb97b889698bfa27ecab
