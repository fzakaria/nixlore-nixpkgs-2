From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: man pages and completion
Date: Wed, 04 May 2022 18:30:18 +0000
Message-ID: <171518.c1117670146@nixpkgs.nixlore.dev>
In-Reply-To: <171518@nixpkgs.nixlore.dev>
References: <171518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171518#issuecomment-1117670146
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid #171338 which updates the package also moves it from buildGoPackage
to buildGoModule so it breaks this.
(Which is the recommended way to do things, as far as I was able to figure out?)

Could you rebase this PR once that is merged? From a quick glance that should
be straightforward.
