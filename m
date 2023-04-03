From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP 8.0 removal
Date: Mon, 03 Apr 2023 18:33:54 +0000
Message-ID: <224505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224505
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP 8.0 will reach end-of-life at the end in November 2023.

This issue is here to track the progress of its removal from `nixpkgs`.


This affects:
* [x] `grocy`
   - `master` [supports PHP 8.1](https://github.com/grocy/grocy/commit/38a4ad8ec480c29a1bff057b3482fd103b036848), not released yet (2023-04-03)
   - #232276
* [x] `limesurvey`
   -  #232276
   - #237389
* [x] `moodle`
   - PR to move to PHP 8.1 : #224491
* [x] `roundcube`
   - PR to move to PHP 8.1 #224494
* [x] `tt-rss`
  - They seem to use PHP 8.1 in [their test suites/Docker images](https://gitlab.tt-rss.org/tt-rss/tt-rss/-/blob/58450486a09d594172c9f5fd6260bb8bc3cc6ed4/.docker/app/Dockerfile#L7), should be OK to upgrade
  - PR to move the module to PHP 8.1 by default: #228492
* [ ] `n98-magerun`
  - Upstream ticket tracking PHP 8.1 progress: https://github.com/netz98/n98-magerun/issues/1275
* [x] `arcanist`
  - Upstream ticket tracking PHP 8 compatibility: https://secure.phabricator.com/T13588 (seems mostly done?)
  - #232272
* [x] Support of PHP 8.0 in `unit`
  - PR to drop PHP 8.0 support: #227026

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224505
