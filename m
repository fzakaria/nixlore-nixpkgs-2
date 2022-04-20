From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: overzealous hsts header usage
Date: Wed, 20 Apr 2022 18:02:26 +0000
Message-ID: <169465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169465
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Strict-Transport-Security` header should only be added if [services.nextcloud.https](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/web-apps/nextcloud.nix#L148) is enabled, right?

https://github.com/NixOS/nixpkgs/blob/147b03fa8ebf9d5d5f6784f87dc61f0e7beee911/nixos/modules/services/web-apps/nextcloud.nix#L910

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169465
