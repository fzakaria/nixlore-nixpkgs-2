From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/network-interfaces: reflect negative settings of `proxyARP`
Date: Thu, 06 Oct 2022 15:27:02 +0000
Message-ID: <194766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194766
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, setting `proxyARP` to true enables `proxy_arp`, but setting it to false doesn't disable it. This is surprising and stateful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194766
base-commit: 550e3ff156ae16e4e0a57014db3bbf67e22bb43c
