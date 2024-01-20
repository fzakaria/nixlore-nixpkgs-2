From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please restore versioned ArangoDB package(s)
Date: Sat, 20 Jan 2024 18:32:01 +0000
Message-ID: <254866.c1902227104@nixpkgs.nixlore.dev>
In-Reply-To: <254866@nixpkgs.nixlore.dev>
References: <254866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254866#issuecomment-1902227104
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The difference and additional benefit the proposed patch has is that the implementor in nixpkgs will also be reminded if the alias becomes stale.

Given that a stale alias (an alias that no longer points to a package that matches the alias name) would negate the protection against accidental upgrade (which is the most important point of my request), this is an important benefit. :)

On the other hand, if the update script is modified to prevent automatic upgrading to a new minor version (like my update script does), then this benefit will become less important.

> Another option is this: would you like to help maintain arangodb? It could really use the help.

Yes, I can try co-maintaining the package. Could you point me to some document that explains what's expected of maintainers in nixpkgs?
