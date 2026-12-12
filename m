From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: set meta.mainDarwinApp on Darwin
Date: Sat, 12 Dec 2026 22:44:57 +0000
Message-ID: <601566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601566
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212224457.gvN6-h1v2JmZP8uqlTgxIhhGdMFKhS3WNsu83eP2dyM@z>

## Evidence

```text
aarch64-darwin  lib.getDarwinApp  missing metadata → Applications/Spotify.app
aarch64-darwin  drvPath / outPath  identical
x86_64-linux     metadata / drvPath / outPath  identical
```

| Field | Value |
| --- | --- |
| AI assistance | OpenAI Codex (gpt-6.2-sol), code and validation |
| Human review | Reviewed by the contributor |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601566
base-commit: 8a41a8d21c89ac74092b599b9dabed314015d58b
