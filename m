From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Sun, 14 Mar 2021 03:28:24 +0000
Message-ID: <116050.c798826310@nixpkgs.nixlore.dev>
In-Reply-To: <116050@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#issuecomment-798826310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cleaned all this up. I've been avoiding doing cleanup, since I was told in a PR review it's wrong to do together with updates :woman_shrugging:

Obviously, opinions will differ on what is okay but, IMO, it is only wrong when it makes reviewing hard by obscuring changes. In this case both changes are trivial and entangled together so I would consider that fair game. If this was a more invasive change (e.g. splitting inputs so that there is one dependency per line), I would probably do that in a separate commit but still in the same PR.
