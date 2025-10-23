From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Thu, 23 Oct 2025 13:39:28 +0000
Message-ID: <138978.rc2455179889@nixpkgs.nixlore.dev>
In-Reply-To: <138978.patch.a898ecbbb901@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev> <138978.patch.a898ecbbb901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#discussion_r2455179889
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix

Commit 2077956e7813 ("nixos/network-interfaces: add a warning for underscores in hostname") should also be reverted as part of this change.
