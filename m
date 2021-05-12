From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] chromium: 90.0.4430.93 -> 90.0.4430.212
Date: Wed, 12 May 2021 18:26:07 +0000
Message-ID: <122507.c840002271@nixpkgs.nixlore.dev>
In-Reply-To: <122507@nixpkgs.nixlore.dev>
References: <122507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122507#issuecomment-840002271
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you have any idea why the build failed here?

Chromium builds on `@ofborg` always fail due to the one hour timeout/limit.

> For some reason even though this change is not merged it seems like there is no cached chromium in Hydra.

Not sure what's happening there but as long as you're using one of the `nixos-` channels that should never happen.
