From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Wed, 09 Sep 2020 07:02:30 +0000
Message-ID: <97217.c689352134@nixpkgs.nixlore.dev>
In-Reply-To: <97217@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-689352134
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: it looks like it's that for some reason jq is not merging arrays while doing a `*` recursive merge. I don't know enough jq to fix it though, sorry. I'll instead go fix the systemd unit option issues [EDIT: done this fix, see #97512] :)
