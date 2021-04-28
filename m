From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Wed, 28 Apr 2021 08:07:45 +0000
Message-ID: <112823.c828245824@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-828245824
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did have `mutableUsers = false`, was only ticked off to this because I was also migrating a disk from one machine to another (and thus users were created in a different order than the UIDs were allocated in its filesystem). I suppose I could have hardcoded UIDs to avoid this, but that shouldn't be necessary if there's state.
