From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Sat, 19 Feb 2022 14:43:09 +0000
Message-ID: <156041.c1046033528@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1046033528
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz this seems to also cause problems when upgrading systems from before the nftables bump.

In my case, these were fixed after a reboot, but it's still a pretty annoying thing, for which we probably should at least make sure there's a release note entry. cc @misuzu
