From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: use Type=notify for pppd
Date: Sat, 11 Feb 2023 12:24:54 +0000
Message-ID: <215814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215814
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pppd started to support systemd's `sd_notify` feature from version 2.4.8. It would be nice to utilize them in the ppp service so that systemd is aware of the exact timings of network establishment.

## Changes needed

1. Change pppd derivation to compile it with systemd feature enabled.
2. Change pppd NixOS module to enable `Type=notify` in the service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215814
