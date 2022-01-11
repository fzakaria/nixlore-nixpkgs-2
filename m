From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Tue, 11 Jan 2022 08:53:14 +0000
Message-ID: <153163.c1009725485@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#issuecomment-1009725485
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our case, we care about American law since GitHub is hosted there, and there were to be a violation, it would be the GitHub repository that will be removed or similar.
Doing `nmigen = amaranth` isn't clearly "fair use" wrt. American trademark law, and I'm leaning on the side that it's probably not legal, however, let's assume it's illegal, what is the trademark owner going to do? Sue the NixOS foundation? They don't make this change, nor do they own the code, They don't even host it! Sue GitHub? Very unlikely.

I'm not recommending that you do the change FWIW, in either case it's of very little importance really.

Some people have told me that packaging Amaranth is somehow also a trademark violation, but that's probably not the case, even if the Amaranth project is somehow violating trademark law. The code contained here merely refers to Amaranth.

IANAL of course, but law isn't as incomprehensible as most people like to imagine (especially EU law is easy to read IMO).
In any case, anyone suing anyone over this tiny change in Nixpkgs is extremely unlikely. If it does happen, we can just handle it then.

I don't see the issue with merging this personally.
