From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbreak nixosTests.ec2-config
Date: Sun, 23 Aug 2020 08:36:49 +0000
Message-ID: <96069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96069
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `ec2-config` NixOS test currently fails, as it tries to download things from the internet while building a new configuration.

**Notify maintainers**
@nlewo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96069
