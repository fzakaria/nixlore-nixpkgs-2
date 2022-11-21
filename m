From: "j-lgs" <j-lgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgbinder: 1.1.25 -> 1.1.26
Date: Mon, 21 Nov 2022 15:15:54 +0000
Message-ID: <202006.c1322217444@nixpkgs.nixlore.dev>
In-Reply-To: <202006@nixpkgs.nixlore.dev>
References: <202006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202006#issuecomment-1322217444
X-GitHub-Login: j-lgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that waydroid's other dependencies were updated in unstable, your most likely right that those fixed it and not this. I was just running a custom overlay with updated dependencies and decided to contribute the applicable package that wasn't updated in nixpkgs.

I wasn't aware that 1.1.27 was released when I made this patch, the changelog doesn't seem like there were any breaking changes from 1.1.26 however so it should be safe to update the package and merge that version.
