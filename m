From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Thu, 07 Sep 2023 22:44:41 +0000
Message-ID: <253879.c1710854701@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1710854701
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the issue go away if you delete and regen the lockfile yourself? It looks like while the top-level `axios` dep does have `resolved` and `integrity` fields, the workspace package dep on `axios` from `packages/appium` does not
