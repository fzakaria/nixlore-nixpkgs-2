From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aioresponses: don't depend on asynctest
Date: Tue, 14 Feb 2023 04:30:11 +0000
Message-ID: <216208.r1296812194@nixpkgs.nixlore.dev>
In-Reply-To: <216208@nixpkgs.nixlore.dev>
References: <216208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216208#pullrequestreview-1296812194
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like it is only required for python < 3.8

https://github.com/pnuckowski/aioresponses/blob/master/tests/base.py#L5

Reviewed-by: hugosenari <hugosenari@users.noreply.github.com>
