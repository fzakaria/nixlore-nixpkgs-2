From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Wed, 30 Mar 2022 20:15:03 +0000
Message-ID: <148618.c1083581479@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1083581479
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this could be ok for now to get in. Cross-compilation will probably not work though, there are currently some regressions in master and/or staging-next preventing gtk3 to (cross-)compile fully:
- libcap
- glib

So we could merge this as-is since it probably still works, or we could try and fix the regressions so this can be properly tested. As long as normal (non-cross) compilation keeps working I don't see much problems in getting this in, but it'll only be useful once the other regressions are fixed anyway.
