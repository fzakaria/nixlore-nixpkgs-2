From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.eth-hash: fix the build by not depending on safe-pysha3
Date: Sun, 21 May 2023 17:55:05 +0000
Message-ID: <233264.r1435572868@nixpkgs.nixlore.dev>
In-Reply-To: <233264@nixpkgs.nixlore.dev>
References: <233264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233264#pullrequestreview-1435572868
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, also maybe safe-pysha3 should be fixed to say `pythonOlder "3.9"` instead of `pythonOlder "3.8"`, as it is broken for < 3.9, not < 3.8.

Reviewed-by: nevivurn <nevivurn@users.noreply.github.com>
