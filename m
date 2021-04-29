From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Thu, 29 Apr 2021 19:21:02 +0000
Message-ID: <120529.c829522870@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-829522870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try and disable `PrivateUsers`, it might interfere with the assigned dialout group. I might move the group into `SupplementaryGroups`.
