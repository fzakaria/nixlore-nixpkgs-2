From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite - vte patch fails to apply.
Date: Fri, 13 Nov 2020 14:08:53 +0000
Message-ID: <103643.c726784542@nixpkgs.nixlore.dev>
In-Reply-To: <103643@nixpkgs.nixlore.dev>
References: <103643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103643#issuecomment-726784542
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thestinger/termite/issues/760

Upstream hasn't updated the vte-ng patchset past 0.56 (I guess the same patches happened to work up until 0.62?), looks like it's ~unmaintained -- perhaps we should just keep vte 0.60 around for vte-ng?
