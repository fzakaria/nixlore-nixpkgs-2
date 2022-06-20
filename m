From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-daemon: remove `CURL_CA_BUNDLE` from sevice
Date: Mon, 20 Jun 2022 17:47:13 +0000
Message-ID: <178350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178350
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This was set [over six years ago](https://github.com/NixOS/nixpkgs/commit/bfebc7342e42ebe7a57c9e21b11ab19579189bfd#diff-2cb0ed310b9b4492829c804417671afe93631ed1ae5a0fcb0f3441c3399dc1ecR168) and it doesn't seem to be needed.

I upgraded my `nixos-unstable` install just a few days ago and started getting ssl failures from the Nix daemon. Removing this line is the only thing that solved it.

Unless somebody has a good argument for why this is still needed I think it should be fine to remove.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178350
base-commit: 2f7188f5641226b9b97c4cfb1344357ffdf0549c
