From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Wed, 22 Jun 2022 22:55:06 +0000
Message-ID: <178511.c1163729491@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1163729491
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out what the problem is, but I don’t know why it arises.

This image

![golden](https://user-images.githubusercontent.com/48802534/175167680-3e103c1d-451c-4b15-bc41-27dbb7ecd93f.png)

when cycled through `reanimate-svg` is rendered instead as

![cycled](https://user-images.githubusercontent.com/48802534/175167713-983d39bc-1b57-40b3-934f-be70a2b27b0e.png)

…but I have no clue why this would happen here and not elsewhere. The only guess I have is that `rsvg-convert` itself is busted somehow.
