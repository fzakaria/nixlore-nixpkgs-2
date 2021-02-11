From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecl: 20.4.24 -> 21.2.1, enable Darwin
Date: Thu, 11 Feb 2021 05:20:41 +0000
Message-ID: <112718.c777209030@nixpkgs.nixlore.dev>
In-Reply-To: <112718@nixpkgs.nixlore.dev>
References: <112718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112718#issuecomment-777209030
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break `maxima-ecl`, at least on Darwin: `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` says
```
error: --- Error ------------------------------------------------------------------------------------------------- nix
while setting up the build environment: getting attributes of path '/usr/lib/libSystem.B.dylib': No such file or directory
1 package failed to build:
maxima-ecl
```
