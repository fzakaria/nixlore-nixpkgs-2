From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keycloak service is broken in recent nixpkgs
Date: Sun, 22 Aug 2021 16:41:55 +0000
Message-ID: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT** This turned out to be pilot error and nothing to do with Keycloak. See comments towards the end of the thread.

### Describe the bug

~Ever since #132225 (Keycloak upgrade to 15.0) our Keycloak installation is broken. The admin console doesn't work (admin password is incorrect) and realms have disappeared. The service appears to be running just fine, but the configuration seems to be missing.~

~Downgrading to 14.0 and redeploying restores Keycloak to a working state again.~

**edit** Sorry, even the Keycloak service with Keycloak 14.0 is broken, sometime after 8da27ef161e8bd0403c8f9ae030ef1e91cb6c475 but before 60e0f94d3aa7ff59315ba594e4d7e7faad578c1d.

We've changed no NixOS configuration from one version to the next, this is just a `nixpkgs` bump.

### Notify maintainers

@ngerstle @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135313
