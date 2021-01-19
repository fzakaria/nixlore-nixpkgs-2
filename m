From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Tue, 19 Jan 2021 13:30:29 +0000
Message-ID: <106449.c762840098@nixpkgs.nixlore.dev>
In-Reply-To: <106449@nixpkgs.nixlore.dev>
References: <106449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449#issuecomment-762840098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not 100% sure why ofborg fail because pkgconfig got removed on master in that file already. Can you try rebasing and removing any occurrence of pkgconfig in this file with pkg-config?

Edit: I found the eval failure. Unrelated. Gimme 10 minutes to fix it.
