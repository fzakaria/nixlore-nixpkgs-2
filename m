From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: init at 1.4.2
Date: Tue, 12 Sep 2023 09:37:51 +0000
Message-ID: <254590.c1715366801@nixpkgs.nixlore.dev>
In-Reply-To: <254590@nixpkgs.nixlore.dev>
References: <254590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254590#issuecomment-1715366801
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi Thanks for the review! I applied all your suggestions & moved package to `by-name`. I’m not sure where `by-name` packages should go in `all-packages.nix` (I don’t think I can omit it, since I need to pass `Security` as per your other comment). I left it in its “category” list, but it no longer has a category, so I’m not sure it’s right.
