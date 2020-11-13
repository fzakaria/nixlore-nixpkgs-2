From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fingerprint support for Lenovo P50 was reverted
Date: Fri, 13 Nov 2020 21:05:23 +0000
Message-ID: <103739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103739
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Lenovo P50 fingerprint reader used to be supported.
This patch
https://github.com/NixOS/nixpkgs/commit/131a28e9f2e5f51e37a60af25379cc236f6b71c7#diff-1c6ffc68dd2dd265ff949ee028fa15deecc82b2604794c7d59cf13b5fa32d4f5
... removed the support.
The standard fprintd package doesn't recognize the fingerprint reader.
What's the rationale for the removal, and is there any hope to get it back?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103739
