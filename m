From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Fri, 11 Sep 2020 20:29:41 +0000
Message-ID: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Removes non-socket activated user D-Bus session. To do this it was also necessary to add a hook that moves systemd user units to a place discoverable through `XDG_DATA_DIRS`. Replaces #67942.

Many CPU hours have died to bring us these two commits.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97801
base-commit: e78b52ede751783703035eac366b55322ecc513d
