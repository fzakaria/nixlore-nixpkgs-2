From: "nivadis" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: nginx: why use of expires 1m?
Date: Thu, 13 May 2021 18:02:15 +0000
Message-ID: <122872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122872
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nextcloud default nginx config did not include the ``expires`` config
see: https://docs.nextcloud.com/server/latest/admin_manual/installation/nginx.html
but expires is set in nextcloud.nix#L703
https://github.com/NixOS/nixpkgs/blob/9abe4174c776625539ffa4c21477e7cf090bb587/nixos/modules/services/web-apps/nextcloud.nix#L703

**Expected behavior**
no expires, the cache option causes problems with the usage of Deck

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122872
