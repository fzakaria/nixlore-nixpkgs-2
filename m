From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish: useOperatingSystemEtc should load conf.d snippets and functions as well as config.fish
Date: Mon, 17 Jul 2023 20:12:46 +0000
Message-ID: <244043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244043
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In our Fish package, the sysconf dir is points to the Nix store, since Fish, like everything, gets its own unique prefix. However, to meet user expectations, we have an option when building the Fish package to have it read from the normal operating system configuration directories (`/etc/fish`) as well. Unfortunately, this setting only plugs into the built-in sysconfdir's `etc/fish/config.fish` file, and doesn't load paths in `/etc/fish/conf.d` or `/etc/fish/functions` correctly.

I would like to find time to fix this bug in the next day or two. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244043
