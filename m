From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppStream data missing from Firefox packages
Date: Thu, 05 Jan 2023 02:37:21 +0000
Message-ID: <209116.c1371704344@nixpkgs.nixlore.dev>
In-Reply-To: <209116@nixpkgs.nixlore.dev>
References: <209116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209116#issuecomment-1371704344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream does provide this, albeit at a strange path

Through the flatpak build, but not for normal builds.

There is this 8y old upstream bug about shipping it on Linux. It isn't wired up anywhere for that to happen currently.
https://bugzilla.mozilla.org/show_bug.cgi?id=1071061

That means we can only achieve a downstream solution for now.
