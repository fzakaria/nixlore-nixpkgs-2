From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nixos-rebuild switch --upgrade: trollius-2.2.post1 not supported for interpreter python3.8
Date: Fri, 19 Mar 2021 20:35:48 +0000
Message-ID: <116950.c803110952@nixpkgs.nixlore.dev>
In-Reply-To: <116950@nixpkgs.nixlore.dev>
References: <116950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116950#issuecomment-803110952
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`trollius` is orphaned by upstream and unmaintained. (It was a Python 2.7-only package.) Unfortunately APScheduler seems to pull this in although it is not required on Python 3.8. (There is a check with with isPy3k, though.)
See `pkgs/development/python-modules/APScheduler/default.nix`
