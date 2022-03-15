From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Tue, 15 Mar 2022 12:15:38 +0000
Message-ID: <163431.c1067918243@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1067918243
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've `sha256-3pAm0UQRSJyCk9ciqXM5tUL6dH8Nl9D1ekqzMLuRgu0=` on 2 conscutive rebuild with `nix-collect-garbage -d` in between, which is not what was in the PR.

Might be that dependencies are not pinned in `plantuml-server` and get different results in different times?
