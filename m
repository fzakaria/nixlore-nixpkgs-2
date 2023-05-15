From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: run systemd service as root user
Date: Mon, 15 May 2023 12:13:34 +0000
Message-ID: <232029.r1426422547@nixpkgs.nixlore.dev>
In-Reply-To: <232029@nixpkgs.nixlore.dev>
References: <232029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232029#pullrequestreview-1426422547
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks reasonable. hope someone finds a way to do this without needing uid/gid 0, but until then this should do fine.

Reviewed-by: pennae <pennae@users.noreply.github.com>
