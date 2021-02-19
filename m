From: "paulperegud" <paulperegud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bee and bee-clef systemd units contain unpatched paths
Date: Fri, 19 Feb 2021 15:38:00 +0000
Message-ID: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both bee.service and bee-clef.service contain ExecStart and ExecStop paths pointing to `/usr/bin/...` instead of `/nix/store/...` 

As a result, units can't be started successfully after installation.

@attila-lendvai

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113697
