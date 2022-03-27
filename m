From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: build with libgpod
Date: Sun, 27 Mar 2022 10:32:53 +0000
Message-ID: <162952.c1079901213@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952#issuecomment-1079901213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to juggle with options here. libgpod propogates a bunch of stuff which is probably unnecessary https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libgpod/default.nix#L32-L33

Let me try to improve that.
