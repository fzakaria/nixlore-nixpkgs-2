From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Tue, 18 May 2021 13:23:30 +0000
Message-ID: <123515.r662074229@nixpkgs.nixlore.dev>
In-Reply-To: <123515@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#pullrequestreview-662074229
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically the commit messages for updates like this follow the pattern of:

"attribute_name: oldversion -> newversion"

which in this case would be:

> _1password-gui: 8.0.33-53.BETA -> 8.0.34

I don't have many opinions on the rest of the packaging here. I like that you're using `lib.makeLibraryPath` in the expression, outside of the string interpolation.

Also, thanks for adding yourself as a maintainer!
