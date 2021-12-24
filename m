From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove util-linux
Date: Fri, 24 Dec 2021 17:50:34 +0000
Message-ID: <152025.r839975635@nixpkgs.nixlore.dev>
In-Reply-To: <152025@nixpkgs.nixlore.dev>
References: <152025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152025#pullrequestreview-839975635
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Beautiful. :chefs_kiss:

Thanks for this! I've had "get rid of this disgusting amalgamation of `sed`s on my TODO list for quite a while, but haven't been able to find time do seriously look into it, unfortunately. Thanks for bringing us one step closer to that!

FWIW, I tested this with `PATH=$fish/bin:$less/bin fish` and then running `command -h` and everything still looked fine.

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
