From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall started before all users created
Date: Tue, 08 Dec 2020 14:24:26 +0000
Message-ID: <106127.c740649973@nixpkgs.nixlore.dev>
In-Reply-To: <106127@nixpkgs.nixlore.dev>
References: <106127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106127#issuecomment-740649973
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig wrote:
> Weird, I shouldn't be maintainer for anything netfilter-related, where did you get that from?

since modules don't have maintainer information, i looked at the commit logs of `firewall.nix` and put a few committers from there who committed things related to the ordering of the firewall service.
perhaps would be useful to add explicit maintainer information to modules too?
