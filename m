From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sun, 08 Jan 2023 10:11:12 +0000
Message-ID: <207547.c1374787817@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1374787817
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @NickCao allow variant with use `/etc/ld.so.cache` file? Need to patch `glibc` to look for a file in `/etc/ld.so.cache` instead of `/nix/store/...-glibc-2.35-224/etc/ld.so.cache`
