From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: gate darwin workarounds behind stdenv.isDarwin to make life on linux easier
Date: Wed, 20 Apr 2022 10:26:41 +0000
Message-ID: <169331.c1103773768@nixpkgs.nixlore.dev>
In-Reply-To: <169331@nixpkgs.nixlore.dev>
References: <169331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169331#issuecomment-1103773768
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer patching only those that are affected as well, however, I know there are those that have a different view. Their view is to apply it for everyone because that way you can detect easily when a patch does not apply anymore and it will more likely be fixed.

Not related to this PR, but I think we need to have a clearer instance about Darwin.

It is clearly a "best effort" platform that causes tons of headaches thanks to the inability of Apple of supplying good sources where we can base our `stdenv` on, that is also constantly changing and breaking things at each update making each upgrade a mess.

Not criticizing the excellent work of the Darwin maintainers, but it really is a platform that is a PITA to work with.
