From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Sat, 09 Jul 2022 08:50:33 +0000
Message-ID: <178256.c1179507485@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179507485
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've triggered a build and I think I really need to mount something on /tmp... I've lost all remote access at some point during the build after growing the tmpfs and hoping it'd fit :/

Well, if it's reproducable as "cross" build (`ARCH=i386`) I'll get around to it eventually and can send the mail; thanks.
