From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifiStable: 5.14.23 -> 6.0.43
Date: Mon, 28 Dec 2020 15:11:37 +0000
Message-ID: <107797.c751744208@nixpkgs.nixlore.dev>
In-Reply-To: <107797@nixpkgs.nixlore.dev>
References: <107797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107797#issuecomment-751744208
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your input. :smile: 

i could not find any information about possible LTS bumps from upstream, afaics 5.6.x is still LTS. i also don't know whether upstream plans to further support the 5.x branch apart from the (really old) LTS release.
the only other current release seems to be 6.0.x, which imho we should maintain as `unifiStable` (possibly rename it to `unifi` for the next release?).
i added a second commit renaming the packages. could this be an appropriate solution?
