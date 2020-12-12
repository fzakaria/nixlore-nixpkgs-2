From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document `dontMoveLib64` variable controlling the fixup phase
Date: Sat, 12 Dec 2020 21:05:02 +0000
Message-ID: <90246.c743870199@nixpkgs.nixlore.dev>
In-Reply-To: <90246@nixpkgs.nixlore.dev>
References: <90246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90246#issuecomment-743870199
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fault. It seems my observation was related to `dontStrip` option which caused inappropriate modification of static libraries. _Apparently I used `dontStrip` in conjunction with `dontMoveLib64`._

Nevertheless the issue is about documenting the `dontMoveLib64` option. Not about it's behavior.
