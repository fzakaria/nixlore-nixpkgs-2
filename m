From: "EmVee381" <EmVee381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Mon, 01 Dec 2025 04:36:45 +0000
Message-ID: <226107.c3594498551@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-3594498551
X-GitHub-Login: EmVee381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found out that the packs downloaded for those workloads have /bin/bash hardcoded in the tools.


~~You just need to make a symlink to /bin/bash as fastest workaround, and then the publish worked for me.~~

> use following @meenzen solution for overcome hardcoded /bin/bash

It would be nice if someone smarter than me came up with a better solution.

Right now I’m working with Avalonia, and I just wanted to check how big the Android APK is, and I ended up spending a whole day on it :))
