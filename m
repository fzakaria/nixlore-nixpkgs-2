From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upterm bin not found
Date: Thu, 18 May 2023 23:08:10 +0000
Message-ID: <232588.c1553765992@nixpkgs.nixlore.dev>
In-Reply-To: <232588@nixpkgs.nixlore.dev>
References: <232588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232588#issuecomment-1553765992
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the confusion here is the distinction between `upterm` and `uptermd`. `upterm` seems to be a client program that you use to share your terminal, whereas `uptermd` is a server program that is used by servers like `uptermd.upterm.dev` and connected to by the `upterm` client.

The `upterm` program doesn't seem to need any special environment, so it probably does not need a NixOS module, and it is sufficient to just add the `upterm` derivation to your `systemPackages`.
