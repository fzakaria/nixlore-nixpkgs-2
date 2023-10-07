From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Sat, 07 Oct 2023 15:23:12 +0000
Message-ID: <202488.c1751737880@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1751737880
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_switching doesn't work_: this is a known issue and I don't think it's something we should invest much effort into improving (though it might be worth detecting this and cancelling a switch). Systems should be rebooted on a regular basis to ensure they're running recent kernels anyway, and upgrading to a new release is generally expected to require a reboot.

_silly configuration_: some good catches there, thanks!

_containers_: maybe @ma27 knows something relevant?

_services on port 53_: these problems are exposed by many of the tests, which is why I put a big checklist in the description and some discussion on here about what the best way to deal with that is.
