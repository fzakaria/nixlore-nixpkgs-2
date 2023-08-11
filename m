From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.linuxBuilder: Fix working directory in documentation
Date: Fri, 11 Aug 2023 15:45:12 +0000
Message-ID: <248554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248554
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the working directory for the `launchctl` service configuration that is mentioned in the documentation, as caught by @MaxDaten in:

https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1674886874

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248554
base-commit: 466e3aa86eebe1f5e92ce755d33051f883b92e41
