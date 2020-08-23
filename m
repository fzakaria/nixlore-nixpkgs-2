From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbreak nixosTests.hocker-fetchdocker
Date: Sun, 23 Aug 2020 09:23:08 +0000
Message-ID: <96075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nixosTests.hocker-fetchdocker` currently tries to download from the docker registry, which obviously doesn't work inside a VM test.

Still, it'd be nice to have a programmatic way to verify the tooling still works.

We should provide an alternative, maybe extend the test to also provide a registry, to which we push a minimal example, and then use the tooling to download it from there.

**Notify maintainers**
@ixmatus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96075
