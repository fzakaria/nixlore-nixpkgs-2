From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Thu, 07 Jan 2021 22:54:38 +0000
Message-ID: <107834.c756436293@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-756436293
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nix-darwin and probably home-manager need to change the foreign-env path as in this diff:
https://github.com/pacien/nixpkgs/commit/d94921db12d9c9e2d3e9c2e6e25e50f03f789ecb#diff-e643907e997ff11fbccddd7dacf176032a320f26f8313eb4b18f435597dca2b0

edit: Yeah, they're already onto it: https://github.com/nix-community/home-manager/pull/1703
