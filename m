From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-fixperms fails if `/var/lib/acme` is a symlink
Date: Tue, 29 Jun 2021 11:12:20 +0000
Message-ID: <128510.c870502863@nixpkgs.nixlore.dev>
In-Reply-To: <128510@nixpkgs.nixlore.dev>
References: <128510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128510#issuecomment-870502863
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like you followed https://grahamc.com/blog/erase-your-darlings. I was using the symlink approach as well, but it stopped working in NixOS 20.09 already, so now I just have `/var/lib/acme` on an extra ZFS dataset.
