From: "DeskworkTrickster" <DeskworkTrickster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic: Use ExecStopPost instead of ExecStartPost for the backupCleanupCommand?
Date: Tue, 19 Jul 2022 12:18:08 +0000
Message-ID: <182089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182089
X-GitHub-Login: DeskworkTrickster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make sense to use `ExecStopPost` instead of `ExecStartPost` for the `restic` `backupCleanupCommand`?

That way the `backupCleanupCommand` can also run when the backup service failed for some reason.

@otavio

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182089
