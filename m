From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Mon, 02 Nov 2020 18:39:39 +0000
Message-ID: <101094.c720653052@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-720653052
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks, this information is really helpful and changes my understanding. For #93327, I can probably skip some, and better yet, I can probably fill in the gaps using pname information and `nix search` from commits before/after to deduce when there are problems with a name. However, I can't afford to miss much because the whole point of #93327 is to catalog niche specific versions of niche tools (the kinds of tools that would have poorly formatted versions).

However, your info presents a bigger problem: so just to confirm, @vcunat you're telling me that `nix-env -qa -f $commit` on one machine can have different output than `nix-env -qa -f $commit` on another machine/OS?

I printed out and dug through all the pnames, versions, names, and attr names for a nixpkg hash so I got a better idea of what they're like
