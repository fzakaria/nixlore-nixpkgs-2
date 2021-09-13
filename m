From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update the documentation for how staging-next works
Date: Mon, 13 Sep 2021 03:40:48 +0000
Message-ID: <137501.c917812060@nixpkgs.nixlore.dev>
In-Reply-To: <137501@nixpkgs.nixlore.dev>
References: <137501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137501#issuecomment-917812060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like: “It must only see commits that do not interfere with the stabilization, primarily non-breaking commits that are fixing issues blocking it from being merged into the master branch. But low risk changes like leaf packages that depend on a feature being stabilized are also acceptable.”

The concern is that it might empower people to push more stuff to staging-next and breaking stabilization (e.g. “surely, this wonʼt break anything”)

I have no idea about the reasoning for why mesa goes there.
