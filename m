From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "alsa-ucm-conf: 1.2.5.1 -> 1.2.6.3"
Date: Mon, 10 Jan 2022 10:51:35 +0000
Message-ID: <154271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154271
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts https://github.com/NixOS/nixpkgs/pull/154038 as it has 5000+ rebuilds but was merged to master, and the update is actually covered by https://github.com/NixOS/nixpkgs/pull/151357.

https://nixpk.gs/pr-tracker.html?pr=154038 this is already in nixos-unstable-small so I am not sure if I am too late to notice this. To be honest I made similar mistakes a while ago and I hope reverting this as soon as possible can be fine.

I think maybe I need to ping @vcunat for this revert?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154271
base-commit: c61a33bc8bcc3cb7c5dcfb302b6642a57483ced9
