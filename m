From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Mon, 21 Jun 2021 04:41:23 +0000
Message-ID: <127382.c864722066@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-864722066
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - mysql uses `/run/mysql/mysql.sock` while most documentation thinks it's under `/var/lib`.

OTOH that's a configuration option. I opened the feature request at https://community.netdata.cloud/t/make-agent-cli-pipe-configurable/1448
