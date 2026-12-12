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
Message-ID: <20261212224457.yCAudFOkERxo2khwz6ryHCSRKTsdlfspM5jUIopyvZI@z>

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
base-commit: e49ccdfbe1c63fab15f068519b8f04d3c81abe1d
