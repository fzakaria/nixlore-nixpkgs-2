From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Mon, 11 Jul 2022 11:32:45 +0000
Message-ID: <180952.c1180298263@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1180298263
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we can add a VM test that makes sure all the userdbd stuff works.  e.g. that we can query `/etc/shadow` through it etc.   Maybe just some calls to `userdbctl` to make sure everything is alright as a smoke test? This just makes sure that we don't accidentally break it with our systemd-specific patches.  Apart from that LGTM.
