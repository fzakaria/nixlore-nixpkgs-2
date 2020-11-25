From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Wed, 25 Nov 2020 20:13:20 +0000
Message-ID: <104849.c733925307@nixpkgs.nixlore.dev>
In-Reply-To: <104849@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#issuecomment-733925307
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the pname/version and fetchFromGitHub changes but a lot of the style changes just look like diff churn to me. I agree with your style choices but I don't think you should be forcing them on these packages' maintainers.

To be clear, all the rebuild-causing changes look like a big improvement. It's just the whitespace changes and `meta = with stdenv.lib;` type stuff that seems unnecessary.
