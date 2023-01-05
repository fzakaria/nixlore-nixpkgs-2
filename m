From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix mongodb to a stable version
Date: Thu, 05 Jan 2023 18:01:03 +0000
Message-ID: <209175.c1372550068@nixpkgs.nixlore.dev>
In-Reply-To: <209175@nixpkgs.nixlore.dev>
References: <209175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209175#issuecomment-1372550068
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Et7f3:
> scons: Reading SConscript files ...
> Mkdir("build/scons")
> scons version: 3.1.2
> python version: 2 7 18 'final' 0
> ...
> ImportError: No module named yaml

Looking at the error message, I'm sure that the fix of `mongodb-4_0` (i.e. adding `python2Packages.pyyaml5` to nixpkgs) will work against #201859...
