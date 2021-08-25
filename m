From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Wed, 25 Aug 2021 09:39:04 +0000
Message-ID: <94952.c905344218@nixpkgs.nixlore.dev>
In-Reply-To: <94952@nixpkgs.nixlore.dev>
References: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-905344218
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! d16a8753d91365d0239eec9549b11e7a61c1c61b (#114817) fixes/avoids the issues came from `CMAKE_OSX_ARCHITECTURES` so I guess we can close this now.

`CMAKE_OSX_SYSROOT` is still set on Linux but at least that didn't seem to cause any issues so far. If someone has time and motivation it might be nice to drop it on Linux as well (like in d16a8753d91365d0239eec9549b11e7a61c1c61b).
