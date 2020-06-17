From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis warns about transparent huge pages support in kernel
Date: Wed, 17 Jun 2020 15:53:20 +0000
Message-ID: <90602.c645460212@nixpkgs.nixlore.dev>
In-Reply-To: <90602@nixpkgs.nixlore.dev>
References: <90602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90602#issuecomment-645460212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the sysctl doesn't work, we can probably also put the suggested line into the `preStart` script. :thinking: 

This should be relatively easy to test, given we have a NixOS vm test :-)
