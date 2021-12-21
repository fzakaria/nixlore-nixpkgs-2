From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.updateWalker: remove because it is not used
Date: Tue, 21 Dec 2021 00:07:46 +0000
Message-ID: <151363.c998360852@nixpkgs.nixlore.dev>
In-Reply-To: <151363@nixpkgs.nixlore.dev>
References: <151363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151363#issuecomment-998360852
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be in the same PR that removes update-walker.sh? (Assuming we actually do want to remove it, I don't know about it.)

 > is running nixos/doc/manual/md-to-db.sh needed?

No, that's only needed if you change the NixOS docs, not the nixpkgs ones like you have here.
