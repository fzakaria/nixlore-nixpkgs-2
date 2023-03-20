From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken non-mainline kernels
Date: Mon, 20 Mar 2023 12:09:26 +0000
Message-ID: <222035.r1348388123@nixpkgs.nixlore.dev>
In-Reply-To: <222035@nixpkgs.nixlore.dev>
References: <222035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222035#pullrequestreview-1348388123
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No problem, LGTM (bcachefs).

Note that I won't try fixing bcachefs on aarch64 right now since it's supposed to be replaced with https://github.com/NixOS/nixpkgs/pull/219446, once I'm able to update the encryption key loading of `nixosTests.bcachefs` to a working version of the new mount helper tool.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
