From: "andOrlando" <andOrlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sat, 10 Dec 2022 19:40:16 +0000
Message-ID: <201081.c1345370027@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1345370027
X-GitHub-Login: andOrlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is supergfxd starting for you guys? I'm getting `thread 'main' panicked at 'The directory /etc/supergfxd.conf is missing', src/config.rs:94:33`. /etc/supergfxd.conf does exist, though it's linked /nix/store which is a read-only system and it tries to open with read, write and create permissions which is most likely the issue.

Let me know if there's a better place to bring this up
