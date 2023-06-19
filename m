From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 19 Jun 2023 17:27:58 +0000
Message-ID: <222354.c1597523841@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1597523841
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy No worries, thanks for working with me/us on this.

I think I'm alright with that caveat -- maybe, ideally the inode is only used if necessary (i.e. if modtime is 0 or 1)?

Is there anything else you need from me?
