From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-minimal: don't clean meta.maintainer
Date: Sun, 05 Jun 2022 18:24:56 +0000
Message-ID: <176386.c1146861118@nixpkgs.nixlore.dev>
In-Reply-To: <176386@nixpkgs.nixlore.dev>
References: <176386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176386#issuecomment-1146861118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now I get why you want to remove this. 

So, again a bit of history. Initially this was added by others who wanted to use this in probably containers or so. Because the build is different I specifically asked for me to be removed. Then, we started using this one for bootstrapping. 

Anyway, when making these kinds of changes, don't forget to ask whether the people being added as maintainer also *want* to be maintainer.
