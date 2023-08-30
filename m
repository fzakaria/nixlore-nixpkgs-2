From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dconf: support cross compilation
Date: Wed, 30 Aug 2023 00:26:30 +0000
Message-ID: <249093.c1698315561@nixpkgs.nixlore.dev>
In-Reply-To: <249093@nixpkgs.nixlore.dev>
References: <249093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249093#issuecomment-1698315561
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, it seems 234615 has fixed this. or at least, `config.environment.etc.dconf.source` cross compiles -- if something downstream or adjacent to it fails i won't know for another few hours. certainly there's no need for this particular patch anymore though 👍️
