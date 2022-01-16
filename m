From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 16 Jan 2022 14:34:52 +0000
Message-ID: <151902.c1013887226@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1013887226
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating to a newer wlroots' version will also mean we will need [this patch](https://chromium.googlesource.com/chromium/src/+/dd4c3ddadbb9869f59cee201a38e9ca3b9154f4d) in all chromium based applications. Otherwise, due to the new protocol version, all these apps will crash with `interface 'wl_output' has no event 4`.

This was also discussed above, starting at https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1002157431

> The patch was included in `v99.0.4766`, so it already hit electron master (v18 nightly, with [request for backport](https://github.com/electron/electron/issues/32487)) and chromium dev (#154668).

Thank you for keeping an eye on this, I hope this will trickle down faster than we expect!
