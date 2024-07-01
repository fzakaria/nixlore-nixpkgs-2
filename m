From: "roastedramen" <roastedramen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/nixos-containers: add forceHostPath option for bindMounts
Date: Mon, 01 Jul 2024 05:29:08 +0000
Message-ID: <155486.c2199268151@nixpkgs.nixlore.dev>
In-Reply-To: <155486@nixpkgs.nixlore.dev>
References: <155486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155486#issuecomment-2199268151
X-GitHub-Login: roastedramen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? Or workaround? I am having the same issue trying to run postgres in a container, haven't been able to get the unix socket to work at all because bind mounting /run/postgresql doesn't work, because it doesn't exist yet on the host
