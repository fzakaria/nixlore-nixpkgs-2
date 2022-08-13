From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-maintenance-mode: Fix missing python-fsutil dependency
Date: Sat, 13 Aug 2022 00:14:06 +0000
Message-ID: <186337.c1213606017@nixpkgs.nixlore.dev>
In-Reply-To: <186337@nixpkgs.nixlore.dev>
References: <186337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186337#issuecomment-1213606017
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing!

The reason it is broken on Darwin is because its new dependency python-fsutil was marked broken. On my darwin-aarch64 machine, I verified that it isn't broken, so I created #186338 to resolve that.
