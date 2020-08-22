From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Sat, 22 Aug 2020 15:14:45 +0000
Message-ID: <90624.c678652725@nixpkgs.nixlore.dev>
In-Reply-To: <90624@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#issuecomment-678652725
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.pixicode` is definitely needed: it's the code that gets executed on the virtual machine on which the whole thing is built.

I've hacked together a scheme for removing *all* `START_*` scripts which don't correspond to the current architecture. There's probably a better way to do it, but it seems to work.
