From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: repackage using buildNpmPackage
Date: Wed, 06 Sep 2023 03:14:32 +0000
Message-ID: <229692.c1707592610@nixpkgs.nixlore.dev>
In-Reply-To: <229692@nixpkgs.nixlore.dev>
References: <229692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229692#issuecomment-1707592610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had to regenerate `package-lock.json` after running `npm upgrade` to fix the build failing on Darwin.

Did you ask upstream to regenerate their lock file? We cannot add 15k lines of code for every single package.
