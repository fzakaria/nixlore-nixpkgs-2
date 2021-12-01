From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Wed, 01 Dec 2021 09:14:54 +0000
Message-ID: <148044.c983440624@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-983440624
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As soon as I run nixos-switch rebuild from a running system, replacing hashedPassword with passwordFile, my /etc/shadow file user hash is removed and replaced by '!' again. So nixos-install and nixos-rebuild act the same way: '!' instead of the hash.
