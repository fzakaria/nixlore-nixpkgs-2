From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Tue, 29 Dec 2020 03:54:35 +0000
Message-ID: <92814.c751937444@nixpkgs.nixlore.dev>
In-Reply-To: <92814@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#issuecomment-751937444
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this would be nice to have! It might later extended or forked to support building Flutter packages too!

I tried verifying on OSX, but my OSX environment is slightly broken right now.

I was unable to verify on Linux due to `hash mismatch in fixed-output derivation '/nix/store/vkb6pj840jggj84fy75kaglxpzk7jksp-dart-sass-deps-1.26.10'`. In fact, this is the same error that ofborg found here. Do we need a different approach to this problem? (Random thought: would a `fromYAML` directive be helpful?)
