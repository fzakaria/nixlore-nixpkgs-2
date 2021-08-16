From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The smartdns module should not write files to /etc
Date: Mon, 16 Aug 2021 09:45:20 +0000
Message-ID: <134303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134303
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
IMO the systemd service file bundled by smartdns is unidiomatic as it requires both `/etc/smartdns/smartdns.conf` and `/etc/default/smartdns` to be present on the system when smartdns already supports specifying the configuration file via a command-line option. We should probably write our own systemd service file.

cc @LEXUGE

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134303
