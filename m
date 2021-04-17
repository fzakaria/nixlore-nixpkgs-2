From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12: 12.0.0-rc5 -> 12.0.0
Date: Sat, 17 Apr 2021 12:53:49 +0000
Message-ID: <119541.c821818313@nixpkgs.nixlore.dev>
In-Reply-To: <119541@nixpkgs.nixlore.dev>
References: <119541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119541#issuecomment-821818313
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos: was it intentional not to bump llvmPackages_latest?

Yes, in the past we often waited a few weeks in case some issues/regressions appear and in case we want to make a few additional changes before it affects a lot of rebuilds. I've currently repurposed https://github.com/NixOS/nixpkgs/pull/116646 for `llvmPackages_latest` (that PR can be replaced in case someone else has time). I didn't perform that change in the past so I'm also not sure how best to test it (I guess a Hydra jobset would make sense?).
