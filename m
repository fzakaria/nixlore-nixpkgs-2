From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kde-applications: 19.12.3 -> 20.04.1
Date: Sat, 27 Jun 2020 16:45:20 +0000
Message-ID: <91571.c650584613@nixpkgs.nixlore.dev>
In-Reply-To: <91571@nixpkgs.nixlore.dev>
References: <91571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91571#issuecomment-650584613
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree on updating all of KDE all at once at this point, but if the target plasma is 5.18 (as in the mentioned PR), I'd rather include a certain revert that fixes animation speeds being slow (8fb203c6b2d).

Alternatively, skip 5.18 altogether, wait until 5.19 is ready to merge, and skip patching frameworks during the 5 minutes it would be needed (probably the way to go)
