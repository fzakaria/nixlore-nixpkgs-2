From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 01 Mar 2021 21:54:39 +0000
Message-ID: <113932.c788325776@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-788325776
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Would you mind rebasing on the latest master and force-pushing? It's a little strange that bumping `fish` would be a mass rebuild...
> 
>     * Could you please squash the "official 3.2.0" commit into `fish: 3.1.2 -> 3.2.0`?

Both done!

>     * Could we save the `fish: execute fish tests` for another PR, so we don't have to wait for the `get rid of the coreutils input` TODO to be addressed?

Of course, we can move the task of running the tests in its entirety to another PR but I'd actually vouch for having any tests _now_ is already an improvement.
