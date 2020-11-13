From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 19:20:21 +0000
Message-ID: <103680.c726986012@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-726986012
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to checkout nixpkgs at 57883ee and cherry-pick ea161a6? If it also crashes, we know it's an upstream bug.

Just did this myself (after figuring out how that works, hadn't done it in a while) and indeed `nextcloud` still crashes after cherry-picking ea161a63070ee425a1937a2d49d2557ca0f88d4f onto 57883eea4a4d8fad22261c11820df6b8abc53f16, so it's almost certainly an upstream bug.
