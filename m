From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: fix util-linux dependencies in install script
Date: Sun, 23 Apr 2023 22:37:19 +0000
Message-ID: <227696.c1519184327@nixpkgs.nixlore.dev>
In-Reply-To: <227696@nixpkgs.nixlore.dev>
References: <227696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227696#issuecomment-1519184327
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please clean up the commits, this has to use a "minimal" util-linux ideally to avoid exploding the "already big" closure size of nixos-install. You can have it by overriding util-linux to disable support for everything except if you can make a case for why we would need something.
