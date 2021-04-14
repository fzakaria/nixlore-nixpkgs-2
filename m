From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Wed, 14 Apr 2021 13:37:18 +0000
Message-ID: <117555.c819524377@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-819524377
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No worries, IMHO, there should be some announcement à la Archlinux breakage to provide user data migration and tooling.

Yeah, I really wish we'd have good standardized tooling for that.

> Now, we have something like stateVersion especially for this case AFAIK.

Yeah, that'd be ideal. Unfortunately it's only for NixOS modules though.
One thing we could certainly do is to merge this for NixOS 21.05 once that is branched of (since it should still be encrypted for users of NixOS 20.09).

> Understood, I still think this PR is really needed as Signal might in a future update breaks everything and use a feature that require absolutely SQLCipher and everyone's state will just go into VeryWrongState™ and it will be definitely not funny.

Agreed.

> Anyone I can ping regarding this?

Not sure, I guess it depends on for what.

If I think of it we could post a GH issue and/or Discord announcement (with instructions and the planned date of the change), merge it (as is) a few days later, and be done with it (for the lack of better alternatives).
