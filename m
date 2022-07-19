From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Tue, 19 Jul 2022 13:54:48 +0000
Message-ID: <179961.c1189085176@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1189085176
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just here to mention that the home-manager CI tests are currently broken because of the extra `-stage4` (but it looks like this will fix it). ~However the `-stage4` isn't there when running the tests from the command line. Any idea why?~ (I'm dumb, it was simply because my ambient nixpkgs was too old)
