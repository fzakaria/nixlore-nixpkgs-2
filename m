From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clickhouse: add package option
Date: Wed, 20 Oct 2021 23:09:11 +0000
Message-ID: <137176.c948102722@nixpkgs.nixlore.dev>
In-Reply-To: <137176@nixpkgs.nixlore.dev>
References: <137176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137176#issuecomment-948102722
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `package` option only makes sense if you **can't** use an overlay because this would imply tons of (unneeded) rebuilds (`systemd` or `sudo` are examples here) or if you need to specify a certain version for the module (e.g. postgres, nextcloud). None of that applies here, so I'd rather close this.
