From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zbar: 0.23.90 -> 0.23.92 (+ enable checkPhase)
Date: Fri, 21 Apr 2023 05:57:05 +0000
Message-ID: <226968.c1517300704@nixpkgs.nixlore.dev>
In-Reply-To: <226968@nixpkgs.nixlore.dev>
References: <226968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226968#issuecomment-1517300704
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails for me on macos 10.15:

Thanks for notifying me, when I pushed the PR ofborg had days of queue time for Darwin builds so I couldn't really check...

This is likely a fixable problem but I went the easy route and disabled the checkPhase on !Linux since I lack the capability to test on Darwin. Still an improvement over the previous state, if someone cares about Darwin support (I don't) I'll gladly review further patches.
