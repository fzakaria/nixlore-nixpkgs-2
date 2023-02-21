From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 fails to launch after recent update
Date: Tue, 21 Feb 2023 19:19:38 +0000
Message-ID: <217344.c1438977462@nixpkgs.nixlore.dev>
In-Reply-To: <217344@nixpkgs.nixlore.dev>
References: <217344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217344#issuecomment-1438977462
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LowYieldFire Since you're on NixOS, I think you might well have something related to https://github.com/ValveSoftware/steam-runtime/issues/562, and not https://github.com/ValveSoftware/Dota-2/issues/2257. We are trying to figure out what is happening in 566, but there are already lots of different people there on different OSs, and it's entirely possible that each of them has a different root cause for their crash.
