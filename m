From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Thu, 13 Aug 2020 12:54:34 +0000
Message-ID: <94315.c673460924@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673460924
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work. You need to obtain some useful output then to track this down. E.g. with `LIBGL_DEBUG=verbose` like in https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-667942575 (but use `export LIBGL_DEBUG=verbose` instead).
