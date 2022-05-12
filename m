From: "peng1999" <peng1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rt-tests: init at 2.3
Date: Thu, 12 May 2022 09:24:47 +0000
Message-ID: <172330.c1124740230@nixpkgs.nixlore.dev>
In-Reply-To: <172330@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330#issuecomment-1124740230
X-GitHub-Login: peng1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @poelzi 
This package will install two python modules into `$(out)/lib/python/`. But currently it is not work well with `python3.withPackages` and we cannot run the modules by running `python -m hwlatdetect` without manually setting `PYTHONPATH` to an obscure `/nix/store` path. Is it possible to fix this?
