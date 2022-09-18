From: "kindrowboat" <kindrowboat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot coerce null to string (M1 Mac)
Date: Sun, 18 Sep 2022 13:30:28 +0000
Message-ID: <217856.c1441946142@nixpkgs.nixlore.dev>
In-Reply-To: <217856@nixpkgs.nixlore.dev>
References: <217856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217856#issuecomment-1441946142
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue when I tried to use nix-darwin with flakes. The README.md example was using an old version of nixpkgs-darwin. Changing it to use the latest version seemed to fix it. I made a PR to update the readme: LnL7/nix-darwin#529 .
