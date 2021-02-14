From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:57:38 +0000
Message-ID: <112145.c778781692@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778781692
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the systemd state: maybe some already started .target or .service with RemainAfterExit was not restarted when I ran `nixos-rebuild switch` to retry the failed upgrade.
