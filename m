From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Thu, 31 Aug 2023 05:37:31 +0000
Message-ID: <208242.c1700396671@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1700396671
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not happy with such uses because it is easy to extrapolate them. with should be regarded as an exception and not a rule.

Then the nixpkgs manual itself should be changed; as it is, it liberally uses `meta = with lib;` - see https://nixos.org/manual/nixpkgs/unstable/#chap-meta.

The nix.dev antipatterns guide warns against using `with` at the top of a Nix file - a reasonable suggestion, but does not mention anything about using `with` in the very predictable/standardised spot of only in `meta`.
