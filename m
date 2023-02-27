From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netcdf-cxx4
Date: Mon, 27 Feb 2023 20:44:10 +0000
Message-ID: <218456.c1447059356@nixpkgs.nixlore.dev>
In-Reply-To: <218456@nixpkgs.nixlore.dev>
References: <218456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218456#issuecomment-1447059356
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not a maintainer of the package, but I'm happy to fix it nonetheless :)

There's an issue in that we don't have a good way of setting HDF5_PLUGIN_PATH appropriately. Maybe I'll come back and fix this at some point, but for now this will do...
