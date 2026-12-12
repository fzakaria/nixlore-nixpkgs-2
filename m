From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: verify Darwin archive before updating
Date: Sat, 12 Dec 2026 22:44:57 +0000
Message-ID: <601568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601568
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Evidence

```text
bash -n pkgs/by-name/sp/spotify/update.sh
17 synthetic scenarios passed
PASS success / unchanged / linux-update / wrong-host / wrong-timestamp / wrong-version
PASS rolling-network / capture-network / replay-network / same-pin
Live Wayback capture: untested
```

| Field | Value |
| --- | --- |
| AI assistance | OpenAI Codex (gpt-6.2-sol), code and validation |
| Human review | Reviewed by the contributor |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601568
base-commit: beff6a6e342a1fede644de95ba2c2bd4aed5d3ab
