From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: init at 1.4.2
Date: Tue, 12 Sep 2023 09:40:18 +0000
Message-ID: <254590.c1715370815@nixpkgs.nixlore.dev>
In-Reply-To: <254590@nixpkgs.nixlore.dev>
References: <254590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254590#issuecomment-1715370815
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and apparently all the code should be in `package.nix`, where it would be used by some magic elsewhere instead of `default.nix`. I’m not sure how to apply `by-name` here then: to granularly pass `Security`, I need to control `callPackage` site.
