From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Tue, 17 May 2022 17:49:54 +0000
Message-ID: <108995.c1129151208@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-1129151208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't believe I actually found a bunch of other Nix users that had this issue, saved me some hair.

One other note, the above works just fine but make sure you match it up to your discord package (i.e., if you use unstable channel, make sure you override unstable)

something like this:
`(unstable.discord.override { nss = nss_latest; })`
