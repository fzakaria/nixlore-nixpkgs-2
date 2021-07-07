From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox: add PGO support
Date: Wed, 07 Jul 2021 06:34:22 +0000
Message-ID: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a draft PR which hopefully will eventually be able to be merged to close issue #76484.

As it stands, I have not built these changes but assume they work as I tested something similar in the past. The biggest issue blocking this is having the hashes for the pgodata get automatically updated. Any insight is appreciated. I am still unsure if how I am going about doing this is even the best way. I have considered making separate packages entirely for the pgodata but exposing them at the top-level seems wrong but that seems to be the only way to update them using the `update-source-version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129503
base-commit: dbdde6249fa068e1d514aeeaeb4618f8dbbb63cb
