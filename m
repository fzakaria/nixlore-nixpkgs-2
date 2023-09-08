From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Fri, 08 Sep 2023 10:45:43 +0000
Message-ID: <253879.c1711465072@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1711465072
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I tried regenerating the lock files using `npm install --package-lock-only` but it attempts and fails to build the entire project when I do that? Wtf?

You have to also add `--ignore-scripts` (yay npm...)

I'll see if I can fiddle with it and figure out what's wrong today
