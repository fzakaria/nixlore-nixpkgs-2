From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: fix IPv6 privacy extensions
Date: Wed, 16 Dec 2020 22:36:25 +0000
Message-ID: <107061.c747081886@nixpkgs.nixlore.dev>
In-Reply-To: <107061@nixpkgs.nixlore.dev>
References: <107061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107061#issuecomment-747081886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this requires yet another rebuild anyways, we should also merge in the [247.2 bump](https://github.com/NixOS/nixpkgs/pull/107067) which seems to include the changes archlinux cherry-picked: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-744641616

@FRidh can you orchestrate these staging merges somehow? 247.1 was merged 3 days ago, but it's not in staging-next yet.
