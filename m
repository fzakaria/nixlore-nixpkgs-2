From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run config test as nginx user
Date: Wed, 12 Aug 2020 11:22:21 +0000
Message-ID: <95249.c672813077@nixpkgs.nixlore.dev>
In-Reply-To: <95249@nixpkgs.nixlore.dev>
References: <95249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95249#issuecomment-672813077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we move the check command into an additional `ExecReload` line of the main unit (which should already run as the right user)?

No because than I cannot add it nginx to the `keys` group and still have the needed privileges. This solution is simpler.
