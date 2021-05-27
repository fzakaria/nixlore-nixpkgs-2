From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Thu, 27 May 2021 07:06:12 +0000
Message-ID: <123065.c849388440@nixpkgs.nixlore.dev>
In-Reply-To: <123065@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#issuecomment-849388440
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Darwin build for this package is failing because node-gyp is attempting to check for the existence of the XCode Command Line Tools. Nixpkgs seems to have a [patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/bypass-xcodebuild.diff) for this, but it's no longer working as intended.

Probably not appropriate to mark this as Linux only though.

> @expipiplus1 They all seem to be unrelated failures.

Great!

I've added the requested comment and rebased. Thanks for the review, @midchildan
