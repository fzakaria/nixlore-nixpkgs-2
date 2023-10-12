From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Thu, 12 Oct 2023 07:28:26 +0000
Message-ID: <258667.r1673460171@nixpkgs.nixlore.dev>
In-Reply-To: <258667@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#pullrequestreview-1673460171
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that #260455 doesn't build on ofborg either (same error as this PR), but indilib does on Hydra ([1](https://hydra.nixos.org/build/236515659), [2](https://hydra.nixos.org/build/236568667)), I think we should merge this and check later if Hydra reports any issues. It appears to be an ofborg problem on Darwin.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
