From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `NIXOS_SWITCH_USE_DIRTY_ENV` escape hatch
Date: Wed, 04 Oct 2023 11:02:04 +0000
Message-ID: <258977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

`NIXOS_SWITCH_USE_DIRTY_ENV` should not be relied on and only exists as an escape hatch because
 - it increases the scope of what the community may have to support
 - users can not decide a priori whether they should use this or not
 - its use can not be configured statically as part of the NixOS config (and should not, for the above reasons)

### Additional context

- Introduced in  https://github.com/NixOS/nixpkgs/pull/258571

### Notify maintainers

@thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258977
