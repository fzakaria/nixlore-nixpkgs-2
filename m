From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nextcloud: Adapt cron frequency to changed upstream requirement
Date: Sat, 30 Oct 2021 12:30:18 +0000
Message-ID: <143840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143840
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.nextcloud.com/server/22/admin_manual/configuration_server/background_jobs_configuration.html

Says that the job should be run every 5 minutes.
Nextcloud shows a warning in the settings screen whenever the last run
was more than 10 minutes ago.

\cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143840
base-commit: 9959be229ab668f2c001d8e302597915d2d244ac
