From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pantheon: cleanup FAQ section
Date: Tue, 16 Nov 2021 02:19:59 +0000
Message-ID: <146203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146203
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As mentioned in FAQ, appcenter does not work currently, the installation instructions should be removed to avoid any confusion, I forgot to clean everything up when doing the 2021-10-27 update.

While it is possible to patch appcenter, I have to admit that maintaining that patch downstream is very hard. I am upstreaming my patch and hope it can be merged soon. I will update the docs again when there is an update.

###### Things done

- [x] Tested building the manual
- [x] Checked the rendered content

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146203
base-commit: 18d56c5c6ef6843903ce5fe4ddc15b931a44d3f0
