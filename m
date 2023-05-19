From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: Fix kallsyms build error on i686
Date: Fri, 19 May 2023 23:15:40 +0000
Message-ID: <232902.c1555364921@nixpkgs.nixlore.dev>
In-Reply-To: <232902@nixpkgs.nixlore.dev>
References: <232902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232902#issuecomment-1555364921
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately Nixpkgs doesn't eval currently on i686 (I guess this is not a regression since people don't care about i686?), otherwise I'd have run nixpkgs-review on this.
Building the PR locally should work fine though, e.g. using `nix-build --system i686-linux -A lkl`.
