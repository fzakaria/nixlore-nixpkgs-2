From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-github: 2.3.2 -> 2.4
Date: Wed, 10 Jun 2020 17:58:39 +0000
Message-ID: <89362.c642168409@nixpkgs.nixlore.dev>
In-Reply-To: <89362@nixpkgs.nixlore.dev>
References: <89362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89362#issuecomment-642168409
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can merge this now. In 8f9e4bef4c95f057b09cf5914933834c2277dc60, the minimal Nix-version to evaluate has been bumped to 2.2 which supports SRI (just confirmed that by building this PR locally with Nix 2.2.2 from `release-19.03`).

@seppeljordan  Please note that this is not the case on `release-20.03`, so if you want to backport patches like this you have to modify the hash using `nix to-base32`.
