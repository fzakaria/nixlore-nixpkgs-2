From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moonraker: unstable-2022-04-23 -> unstable-2022-11-18, nixos/moonraker: fixes
Date: Mon, 21 Nov 2022 19:20:14 +0000
Message-ID: <201963.c1322536950@nixpkgs.nixlore.dev>
In-Reply-To: <201963@nixpkgs.nixlore.dev>
References: <201963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201963#issuecomment-1322536950
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just remove `configDir` to keep things simple. We could make it an `internal = true;` option and throw an error if it's set with a message suggesting a migration path. Any opinions?
