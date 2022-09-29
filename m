From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: fix building emulated x86_64-darwin with jemalloc on aarch64-darwin
Date: Thu, 29 Sep 2022 23:42:57 +0000
Message-ID: <193403.c1262940764@nixpkgs.nixlore.dev>
In-Reply-To: <193403@nixpkgs.nixlore.dev>
References: <193403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193403#issuecomment-1262940764
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it was a leaf package I'd agree.

By "leaf package", do you mean a non-dependency, or something else? Not familiar with that terminology.

Also: did you mean to swap the commit ordering on the latest push? (It was originally fix then re-enable IIRC, but now it's the reverse. If it was intentional, that's fine (why though?), just noting it in case it was a mistake.)
