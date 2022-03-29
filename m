From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 29 Mar 2022 22:04:29 +0000
Message-ID: <148618.c1082415834@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1082415834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I [heard](https://github.com/NixOS/nixpkgs/pull/166199#issuecomment-1081692672) about this literally minutes after finishing #166219, which does the same thing.

This PR is way cleaner than what I wrote; it was clearly written by somebody who understands the gtk build process better than I do.

Please merge this, or at least mark it not-a-draft, so I can close #166219.

If there is still resistance to merging this, please consider merging the parts that aren't problematic (i.e. everything except introspection-disablement) plus a comment explaining that this is only partial support and perhaps a link to this discussion.  It would have saved me a lot of wasted effort struggling with that (*^@!&^!$^ `post-install.py` script if I had encountered a comment like that or an implementation as elegant as this one.
