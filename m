From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Thu, 18 Mar 2021 22:36:54 +0000
Message-ID: <112083.c802356077@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-802356077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is finally ready for review. Took a bunch of iterations to get it to this point, some of which I haven't rebased away, so I recommend to review the end result instead of the commits.
I've purposefully left one WIP commit, which is the one about the stdenv addition. I'd like to redo that one in a simpler way that doesn't mess with hooks, but doing so requires a mass-rebuild, which is annoying when you want to try it out. I'll make sure to remove it before merging and then create a follow-up PR for the stdenv addition.
