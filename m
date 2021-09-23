From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect documentation for networking.wireless.iwd.settings option
Date: Thu, 23 Sep 2021 19:40:26 +0000
Message-ID: <139218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139218
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

From what I understand, the documentation of the new `networking.wireless.iwd.settings` option is not quite correct.

The linked [wiki page](https://iwd.wiki.kernel.org/networkconfigurationsettings) describes configuration options for individual networks in `/var/lib/iwd/*` while the derivation creates `/etc/iwd/main.conf`. I don’t think there’s a wiki page for those options, but they are described on a [man page](https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/src/iwd.config.rst).

In the provided examples, I think the `AutoConnect` option only applies to individual networks and doesn’t do anything in `main.conf`.

### Notify maintainers

@mic92 @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139218
