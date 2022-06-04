From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change hashes to SRI format
Date: Sat, 04 Jun 2022 19:48:05 +0000
Message-ID: <176283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176283
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The various hashes should be unified to the most recent SHA256 SRI format.

### Steps to reproduce

A simple RG can find them. I have tried 

```
rg 'sha256 = "(sha256:|)...................................................."' 

```

and found the files below:

http://ix.io/3Zoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176283
