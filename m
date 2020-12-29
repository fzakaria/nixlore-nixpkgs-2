From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make nextcloud php package customizable
Date: Tue, 29 Dec 2020 11:08:16 +0000
Message-ID: <107875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107875
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many nextcloud extensions like https://apps.nextcloud.com/apps/facerecognition need additional php extensions that are not part of the [extension enabled for nextcloud](https://github.com/NixOS/nixpkgs/blob/2f47650c2f28d87f86ab807b8a339c684d91ec56/nixos/modules/services/web-apps/nextcloud.nix#L16).

It would be great to either:

* Provide an option to override the php package nextcloud uses, i.e. `services.nextcloud.php.package`

Or:

* Provide an option `extraPHPExtensions`, and make the current extension selection its default value

I'm opening this as an issue to get some feedback on what the better option is, and to get the naming right.

CC maintainers @schneefux @bachp @globin @fpletz @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107875
