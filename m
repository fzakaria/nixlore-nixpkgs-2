From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Wed, 14 Jun 2023 14:32:58 +0000
Message-ID: <237759.c1591341997@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#issuecomment-1591341997
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I like the idea of cleaning up /tmp by default, but it definitely needs an entry in the release notes.

>Systemd should have /tmp/ as a tmpfs

What's your source for this?

>On NixOS, with nix using /tmp/ to build, it make sense to not use tmpfs

Someone recently suggested that Nix should probably be using `/var/tmp` and not `/tmp` for builds, which sounds right to me; maybe doing that and enabling tmpOnTmpfs by default would be better?
