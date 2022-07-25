From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Mon, 25 Jul 2022 17:54:05 +0000
Message-ID: <181819.c1194414864@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1194414864
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be wrong about "vulkan things" and it needs extra attention, because of this issue https://github.com/NixOS/nixpkgs/issues/182539.
However, selecting `wineWowPackages.staging` after this PR https://github.com/NixOS/nixpkgs/pull/182850 might solve this problem.
But I can't test this due to lack of space and a different OS on the current working machine
