From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 14:24:40 +0000
Message-ID: <144955.c962619978@nixpkgs.nixlore.dev>
In-Reply-To: <144955@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#issuecomment-962619978
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The policy says that this isn't allowed for python libraries.

I think this makes sense, since this would make packages using `click` and `click_7` impossible to combine.

> Since this doesn't have any reverse dependencies and it appears to be designed to be principally called as a cli tool, would converting this to be an application be an option?

Seems to be the way to go.
