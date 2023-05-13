From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 19:11:40 +0000
Message-ID: <231127.c1546733106@nixpkgs.nixlore.dev>
In-Reply-To: <231127@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#issuecomment-1546733106
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * 3dinfo, replace with hwinfo

`hwinfo` doesn't exist on Darwin, I guess.

> * who, replace with getent or something

`getent` doesn't exist _natively_ (i.e. via `pkgs.netbsd.getent`) on Darwin, where `/usr/bin/who` exists. So that's not an issue on Darwin.
