From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life mongodb versions
Date: Wed, 22 Feb 2023 22:25:56 +0000
Message-ID: <195448.c1440895561@nixpkgs.nixlore.dev>
In-Reply-To: <195448@nixpkgs.nixlore.dev>
References: <195448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195448#issuecomment-1440895561
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
I can only speak for `unifi`. The update and restore from `mongodb-3_4` to `mongodb-4_2` can run without issues. Unfortunately it cannot run from `3_4` to `4_4`. So the upgrade from `22.11` to `23.05` will be very bumpy for the users of `unifi`.
(See https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1371303817) . We'll need `3_4` -> `4_2` -> `4_4`
I'll prepare something for the release notes, but when we remove `mongodb-4_2` there will be a second migration step necessary.  
EDIT:
Also, unifi (even the newest version 7) is officially build and tested against mongodb version 3.6, even though it is EOL for some time now
