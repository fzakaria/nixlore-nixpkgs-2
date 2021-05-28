From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 12:59:30 +0000
Message-ID: <113957.c850401467@nixpkgs.nixlore.dev>
In-Reply-To: <113957@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#issuecomment-850401467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, I forgot we do not have a separate `flashback.enable` option. Reverted back to `mkEnableOption` in b2f86e66629.
