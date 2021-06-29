From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-fixperms fails if `/var/lib/acme` is a symlink
Date: Tue, 29 Jun 2021 08:02:50 +0000
Message-ID: <128510.c870372146@nixpkgs.nixlore.dev>
In-Reply-To: <128510@nixpkgs.nixlore.dev>
References: <128510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128510#issuecomment-870372146
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll give that a try, thanks. I guess it is true that this would be a problem for any systemd service, but acme-fixperms is the only one actually having problems on any of my systems.
