From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: preserve the Darwin code signature
Date: Sat, 12 Dec 2026 22:44:57 +0000
Message-ID: <601567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601567
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212224457.a6f0EXkXNQOVjNvmCkN-oWG28scVP-T9BrCRBW4x108@z>

## Evidence

```text
https://github.com/NixOS/nixpkgs/pull/575992
Spotify 1.2.98.301 · aarch64-darwin · macOS 27.2.1 · nixpkgs c555305170f8b
Read-only mount / undmg / pre-fixup copy  codesign --verify --deep --strict  exit 0
Stock Nix build and stock fixup replay    codesign --verify --deep --strict  exit 1
Stock fixup with dontStrip                codesign --verify --deep --strict  exit 0
Stock fixup error: code has no resources but signature indicates they must be present
```

| Field | Value |
| --- | --- |
| AI assistance | OpenAI Codex (gpt-6.2-sol), code and validation |
| Human review | Reviewed by the contributor |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601567
base-commit: a17f07738077750ad5f755481bf804072b56260b
