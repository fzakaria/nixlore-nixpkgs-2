From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning when switching to different host
Date: Sat, 12 Mar 2022 06:26:55 +0000
Message-ID: <163768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163768
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add a warning when switching to a system with a different hostname?

Today I accidentally `nixos-rebuild switch`ed my laptop to one of my servers, and this is probably the third time I've done so...

It would be really useful if the `nixos-rebuild` script could warn the user if they are trying to switch to a completely different nixos configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163768
