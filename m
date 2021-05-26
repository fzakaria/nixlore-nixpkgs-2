From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Wed, 26 May 2021 16:35:13 +0000
Message-ID: <123065.c848926683@nixpkgs.nixlore.dev>
In-Reply-To: <123065@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#issuecomment-848926683
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build for this package is failing because node-gyp is attempting to check for the existence of the XCode Command Line Tools. Nixpkgs seems to have a [patch][1] for this, but it's no longer working as intended.

This can probably go to another PR too.

Related: #102973

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/bypass-xcodebuild.diff
