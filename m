From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Mon, 02 May 2022 17:11:00 +0000
Message-ID: <168954.c1115134626@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1115134626
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree, this has already caused a greater fallout than I was expecting. I will make a PR that optionalizes this, with the default being off.

However, the generated `nix-generated-autoload` file consists of `#'load` calls which are called with arguments, that they should not raise errors. @myguidingstar , if you can figure out which packages caused the breakage for you, then I would be very curious.
