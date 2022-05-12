From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba installed and zed running by default (even without using zfs)
Date: Thu, 12 May 2022 00:45:03 +0000
Message-ID: <172637.c1124413826@nixpkgs.nixlore.dev>
In-Reply-To: <172637@nixpkgs.nixlore.dev>
References: <172637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172637#issuecomment-1124413826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, zed should definitely not be running on machines without zfs. This seems really surprising. I don't know how to avoid pulling in samba... maybe a "light" zfs build by default.
