From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopengl: use secure pillow
Date: Thu, 03 Jun 2021 15:58:20 +0000
Message-ID: <125352.r675451763@nixpkgs.nixlore.dev>
In-Reply-To: <125352@nixpkgs.nixlore.dev>
References: <125352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125352#pullrequestreview-675451763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That is because python2 is used here https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/displaycal/default.nix#L15.

This PR would mix python versions and can't be merged like this.
