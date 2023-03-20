From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Mon, 20 Mar 2023 17:28:38 +0000
Message-ID: <218171.c1476651996@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#issuecomment-1476651996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I tested this on my gitea installation and noticed that patches to the assets through overlays where ignored. Since buildGoModules has no finalAttrs support I went with an older ``let self = ... in self`` cosntruct.~~ 🤦🏼 my patching is just to brittle. Sorry for the noise.

LGTM from me now. Thanks for the patience!
