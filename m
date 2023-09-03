From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 17:47:37 +0000
Message-ID: <252821.c1704362324@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1704362324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this, and I'm only interested on the server part.

Then you need an extra `buildNpmPackage` for the server subdirectory.



> now I get another package that is not listed on the `package.json` (`vscode-uri`).

That's used in the server subdirectory.
