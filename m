From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Thu, 25 Nov 2021 17:17:12 +0000
Message-ID: <146488.c979370160@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-979370160
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build log of `php80Extensions.xmlreader`on master, it currently just skips all tests, so I'll just `doCheck = false` and will merge this tomorrow (aka in the next 24 to 48 hours), if nobody objects.
