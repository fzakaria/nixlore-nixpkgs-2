From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 16 May 2021 23:53:12 +0000
Message-ID: <123279.c841897811@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-841897811
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be the same error was the one I fixed previously: https://hydra.nixos.org/build/143059644
> 
> Maybe we are up for more of these? We might want to consider reverting / rewriting [77e97ac](https://github.com/NixOS/nixpkgs/commit/77e97ac4cac8af9578fa328c5cac5eaa4597da56) instead?

I would probably just pass the version as a passthru. `passthru = { major = ...; majorMinor = ...; }`. I think the use of `pname` and `version` is the more correct route, so I would prefer not to revert those changes.
