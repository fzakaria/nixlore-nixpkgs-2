From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Wed, 11 May 2022 01:14:20 +0000
Message-ID: <172237.c1123073762@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1123073762
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Note that the RFC specifically mentions SecureBoot.

Yeah, that's why I was thinking it may be out-of-scope, I was thinking we might be able to use bootspec as a standardized way to either forward some information to different bootloaders or use it for gathering information to implement such a scheme for verified boot.

>This is one of the very reasons it isn't appropriate to make those keys part of the system's closure: the policy of which keys and when they rotate is infinitely variable, and these parameters are very likely independent of a specific system closure

Okay, that's something I misunderstood. I didn't realize the bootspec document is part of the closure itself, in which case that throws my idea completely out, since we then can't guarantee things, thus ruining the entire point.
I'll have to think of a different method then, thank you for enlightening me.
