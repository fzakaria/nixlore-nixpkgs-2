From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply patch fixing crashes
Date: Wed, 04 May 2022 19:24:42 +0000
Message-ID: <171113.c1117735838@nixpkgs.nixlore.dev>
In-Reply-To: <171113@nixpkgs.nixlore.dev>
References: <171113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171113#issuecomment-1117735838
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe something else is different for me besides just the AMD GPU. I tested by setting my nixpkgs flake input to the branch of this PR. Perhaps others overrode `xorgserver` and applied the patch manually? There's an off chance that this could explain the difference. Especially if the override somehow doesn't propagate to the right places.
