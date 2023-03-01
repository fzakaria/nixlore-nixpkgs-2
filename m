From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuration Option Request: /etc/machine-info
Date: Wed, 01 Mar 2023 16:42:06 +0000
Message-ID: <219017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219017
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Project description

The file at `/etc/machine-info` defines a few options that let users customize how their machine is displayed and understood by other machines.  Of particular interest is the `PRETTY_HOSTNAME` option, which lets users give their machine a display name that may include spaces and unicode/emoji, as well as `ICON_NAME`, which allows setting an icon for a machine.

The full list of options can be found here: https://www.freedesktop.org/software/systemd/man/machine-info.html

### Notes

If it's possible, I'd like to try implementing this myself, as a first issue, since it seems easy enough.  However, before I started that, I wanted to check
- that this is a change that would be accepted
- the preferred way of implementing this (I was thinking `environment.machineInfo` as an attribute set containing a couple hardcoded options and an `extraOptions` attribute set)
- where an implementation should go.  `:/nixos/modules` is big and still a little unfamiliar to me, so I wasn't quite able to pinpoint the exact module that this addition should go into

I looked and wasn't able to find any other issues requesting this feature, although I may have missed one.

Also, I couldn't find an issue template for requesting a new configuration option, so I hope I've provided sufficient information here.  Please let me know if there is more information I can provide.

**Metadata**

* homepage URL: https://www.freedesktop.org/software/systemd/man/machine-info.html
* source URL: https://www.freedesktop.org/software/systemd/man/machine-info.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219017
