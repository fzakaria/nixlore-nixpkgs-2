From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-fixperms fails if `/var/lib/acme` is a symlink
Date: Tue, 29 Jun 2021 07:02:10 +0000
Message-ID: <128510.c870317758@nixpkgs.nixlore.dev>
In-Reply-To: <128510@nixpkgs.nixlore.dev>
References: <128510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128510#issuecomment-870317758
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That holds for any systemd service. `StateDirectory` must not be a symlink. Can you use a bind mount instead?
