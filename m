From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sourcehut: many missing /query-locations for nginx config
Date: Wed, 16 Nov 2022 02:14:46 +0000
Message-ID: <201424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201424
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On 5f588eb4a958f1a526ed8da02d6ea1bea0047b9f (nixos-unstable) the `services/misc/sourcehut`-module is missing most of the nginx `/query`-locations for the `*-api`-services (e.g git, hg, builds, paste, man, list, hub, todo) and therefore is not functioning.
Similar to how it is already defined for the metasrht-api, https://github.com/NixOS/nixpkgs/blob/5f588eb4a958f1a526ed8da02d6ea1bea0047b9f/nixos/modules/services/misc/sourcehut/default.nix#L1314-L1332

### Notify maintainers

@tomberek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201424
