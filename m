From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Tue, 30 Mar 2021 15:31:41 +0000
Message-ID: <117731.c810358088@nixpkgs.nixlore.dev>
In-Reply-To: <117731@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#issuecomment-810358088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. It failed when I ran it via nix-review but it worked when I did it with `nix-build`. I'm using a pristine Mac that does not have any configurations beyond the initial single-user installation.

nixpkgs-review turns on sandbox. This is disabled on darwin for the next release.
