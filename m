From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 17 May 2021 09:23:58 +0000
Message-ID: <123279.c842168795@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-842168795
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This seems to be the same error was the one I fixed previously: https://hydra.nixos.org/build/143059644
> > Maybe we are up for more of these? We might want to consider reverting / rewriting [77e97ac](https://github.com/NixOS/nixpkgs/commit/77e97ac4cac8af9578fa328c5cac5eaa4597da56) instead?
> 
> I would probably just pass the version as a passthru. `passthru = { major = ...; majorMinor = ...; }`. I think the use of `pname` and `version` is the more correct route, so I would prefer not to revert those changes.

Sounds good. Do you want to open a PR for that?
