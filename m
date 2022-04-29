From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Fri, 29 Apr 2022 02:33:18 +0000
Message-ID: <170123.c1112824151@nixpkgs.nixlore.dev>
In-Reply-To: <170123@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#issuecomment-1112824151
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's fine, as the VM test eventually fails due to timeout.

then perhaps set `meta.timeout = X;` so that it doesn't take a couple of hours
