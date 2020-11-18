From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Wed, 18 Nov 2020 22:25:55 +0000
Message-ID: <104094.c729996203@nixpkgs.nixlore.dev>
In-Reply-To: <104094@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#issuecomment-729996203
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make user@ services fail when using with the hardened profile. Specifically [this line of the hardened profile](https://github.com/NixOS/nixpkgs/blob/b6e21a7/nixos/modules/profiles/hardened.nix#L20) and [this issue](https://github.com/systemd/systemd/issues/12955#issuecomment-508490893) marked as "not supported".

There are several solutions to this and it definitely should not block this, but I thought it was worth noting.

cc @joachifm (because of the hardened profile).
