From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 19.1 -> 19.2
Date: Mon, 11 Oct 2021 16:10:51 +0000
Message-ID: <141049.c940164731@nixpkgs.nixlore.dev>
In-Reply-To: <141049@nixpkgs.nixlore.dev>
References: <141049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141049#issuecomment-940164731
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $  nix-prefetch-url --unpack https://github.com/xbmc/xbmc/archive/19.2-Matrix.tar.gz
> path is '/nix/store/7828wmn05p8fdfmgpb0l7dkyhkv5hfqd-19.2-Matrix.tar.gz'
> 0lza2m4b6jv1x4bpvy529bi1j0yk8p5xsnxyjxw34h73b73bp6f3
> ```
> 
> Is it just me or has the archive changed?

Very strange. I don't have access to the machine where I'm running kodi (and that I grabbed the initial archive on) right now, but I get the same result as you when running `nix-prefetch-url`. I don't know if upstream changed their archive or I messed this up somehow.

I can't look into this any further right now, but if someone else can submit a patch to update the hash that would be great. Otherwise I'll try to do it as soon as possible, but it'll probably be a couple of days :/
