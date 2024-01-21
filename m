From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Sun, 21 Jan 2024 20:32:34 +0000
Message-ID: <200120.c1902753858@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1902753858
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I got the tarball dependencies working by using the new `customSourceBuilders` mechanism, which is pretty cool.

Sadly, it turns out the program only supports flutter `3.10.*`, which is lower than the lowest flutter version currently on nixpkgs.
Also, other than the flutter version, the `.env` system would need to be patched too to only require it at runtime.

Here's the current code: https://github.com/TomaSajt/nixpkgs/blob/spotube/pkgs/by-name/sp/spotube/package.nix
