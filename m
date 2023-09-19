From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 15:56:15 +0000
Message-ID: <253764.c1725941526@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1725941526
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changes home-assistant.nix and pkgs/servers/monitoring/plugins/default.nix.  Reviews for them would be appreciated.

@ofborg test systemd home-assistant

I find files to change using `rg apparmor ping` and `rg wrappers ping`.

I do not change wrappers for other ping variants.  I test `fping` and `cnping` and both of them do not work without wrapping.
