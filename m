From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Tue, 04 Jan 2022 07:41:47 +0000
Message-ID: <153087.c1004587257@nixpkgs.nixlore.dev>
In-Reply-To: <153087@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#issuecomment-1004587257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, this was tested using the backport to 21.11 in https://github.com/bgamari/nixpkgs/tree/wip/rpi-pipewire-21.11 (which also upgrades `pipewire` to 0.3.42). Perhaps this should be merged to nixos-21.11?

No strong opinion on that but since is a non-trivial change of the package, we should gives this some weeks in the nixos-unstable channel to see if there any regressions.
