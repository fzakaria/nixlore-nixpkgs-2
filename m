From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Fri, 07 Aug 2020 22:25:21 +0000
Message-ID: <94891.r463669585@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#pullrequestreview-463669585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that you're trying to evaluate ANOTHER derivation from the src fixed output derivation.

Please move all the relevant packaging detail from upstream to here.

@cdepillabout please help with haskell packaging :)
