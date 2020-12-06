From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: build from github source
Date: Sun, 06 Dec 2020 15:54:37 +0000
Message-ID: <89329.c739522316@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329#issuecomment-739522316
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a PHP extension developer that uses NixOS, testing against php master has been a pain. Although, personally, I think it would be ideal to fetch the official release tarballs instead of those from GitHub for the actual derivations, it would be very nice for an easy way to override the src with php master from GitHub. I suspect the other changes in the PR are required for that to work correctly?
