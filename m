From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.2 -> 15.7.2
Date: Wed, 28 Dec 2022 22:15:24 +0000
Message-ID: <207127.c1366955853@nixpkgs.nixlore.dev>
In-Reply-To: <207127@nixpkgs.nixlore.dev>
References: <207127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207127#issuecomment-1366955853
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this release, we were forced to come up with a solution on properly handling vendored dependencies, as gitlab has introduced even more of those.

The good news: No more manually editing the `VENDORED_GEMS` in the update.py with each new release.
