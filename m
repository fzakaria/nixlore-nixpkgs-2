From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak module cannot be built
Date: Wed, 30 Jun 2021 09:22:46 +0000
Message-ID: <128757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128757
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While building the configuration for the keycloak NixOS module a server gets started which just runs forever instead of building the actual configuration. Seems like a WildFly server gets started within the build process of `keycloak-config`. The server is just listening so the whole build never finishes.

**To Reproduce**

Enable `services.keycloak` and build the configuration.

**Expected behavior**

The configuration gets built correctly.

**Screenshots**


![](https://user-images.githubusercontent.com/1436960/123935912-f4c6f980-d994-11eb-917f-12aac1e13140.png)

**Additional context**

Add any other context about the problem here.

**Notify maintainers**

@talyz

**Metadata**

Using latest nixpkgs from master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128757
