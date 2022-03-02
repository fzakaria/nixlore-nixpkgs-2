From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: backport systemd socket activation
Date: Wed, 02 Mar 2022 22:49:17 +0000
Message-ID: <161690.c1057471386@nixpkgs.nixlore.dev>
In-Reply-To: <161690@nixpkgs.nixlore.dev>
References: <161690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161690#issuecomment-1057471386
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While writing a test I noticed that the permission of the socket are too strict to be useful. Changing the services UMask does not seem appropriate. We should probably put this off until systemd's socket activation makes it into xandikos, see <https://github.com/jelmer/xandikos/pull/155>.
