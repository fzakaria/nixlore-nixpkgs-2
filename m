From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Tue, 22 Nov 2022 14:16:06 +0000
Message-ID: <181422.c1323747258@nixpkgs.nixlore.dev>
In-Reply-To: <181422@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#issuecomment-1323747258
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah literally something like changing `cp -r * $out` to `cp -r * $out/share/starsector` and adjusting the paths should work great - maybe I'll do it, just havent got around making it in this PR
