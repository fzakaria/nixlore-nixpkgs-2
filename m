From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: New `intermediates` output
Date: Sun, 05 Feb 2023 06:47:23 +0000
Message-ID: <213817.c1416958314@nixpkgs.nixlore.dev>
In-Reply-To: <213817@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817#issuecomment-1416958314
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 I think the full functionality in https://github.com/NixOS/nixpkgs/pull/212107 could be pretty neat, but I'm not sure how obvious just the functionality in this PR would be to use.

Would you be willing to add a test for this functionality to `pkgs/test/haskell/` (if that makes sense)?  That might also work well as an example of how the new `intermediates` output could be used.
