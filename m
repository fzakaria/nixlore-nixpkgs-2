From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Fri, 07 May 2021 01:55:59 +0000
Message-ID: <121972.c834001086@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-834001086
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not blocking per se, but would need to be merged in case it's forgotten.

 - #121450
 - #121720
 - #121834

The one about the Raspberry Pi image would need *something else on stable* if for any reason we cannot land it before the branch-off. Well, it'd need to be applied as it is on 21.05 even if we ended up not wanting it right now in unstable.

The other two I intend to merge by next week if it's not done beforehand. Neither of which are breaking changes or new features, mainly correctness changes for ARM installers.
