From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Thu, 12 Oct 2023 18:38:37 +0000
Message-ID: <253879.c1760181362@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1760181362
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it alright if I mark #254420 as closing this issue?

Technically the initial issue reported is due to a busted upstream lockfile (I wonder if https://github.com/jeslie0/npm-lockfile-fix would fix it...), but the only other thing preventing appium from being packagable is #254420 and the lockfile is an upstream issue that would need to be fixed there
