From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 17:42:00 +0000
Message-ID: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The "MultiMC" name cannot be used when redistributing MultiMC, according to [its README](https://github.com/MultiMC/MultiMC5#forkingredistributing).

Based on discussion on their Discord server, Nixpkgs should either patch MultiMC to change the name or package the official binaries without redistributing them.

From my understanding, while granting explicit permission to use the name similar to Firefox would be fine in the short term, MultiMC will require OAuth credentials in the future and they're reluctant to give distributions permission to use them.

### Notify maintainers
@cleverca22 @starcraft66 

### Metadata
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: multimc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131983
