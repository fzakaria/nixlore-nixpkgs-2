From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cairo.h` not found
Date: Tue, 17 May 2022 12:58:19 +0000
Message-ID: <173392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173392
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to package an application that depends on the `cairo` package and uses the `cairo.h` file.
The problem is that the `cairo`package does not expose the `cairo.h` file.

### Steps To Reproduce

In #173391 use `nix-build -A activate-linux`.

### Expected behavior

I expected that the `cairo.h` file would be exposed like the way other distros package managers expose it.

### Notify maintainers

No maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173392
