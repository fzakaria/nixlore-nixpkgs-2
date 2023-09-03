From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 15:44:05 +0000
Message-ID: <252821.c1704338532@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1704338532
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to use `buildNpmPackage` four times.
And then you probably have to remove the postinstall script from package.json.
