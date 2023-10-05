From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 15:08:47 +0000
Message-ID: <258863.c1749099928@nixpkgs.nixlore.dev>
In-Reply-To: <258863@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#issuecomment-1749099928
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just one more thing: `spla` fails on Darwin. Limit `spla` and `spfft` to Linux?

Unfortunate, but only due to missing OpenMP libraries :thinking: Probably easy to fix if one has any knowledge about darwin. I haven't, so yes, have limited to linux :smile:
