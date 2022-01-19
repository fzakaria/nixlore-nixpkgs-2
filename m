From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 5.9 -> 6.0
Date: Wed, 19 Jan 2022 14:13:32 +0000
Message-ID: <155636.c1016504816@nixpkgs.nixlore.dev>
In-Reply-To: <155636@nixpkgs.nixlore.dev>
References: <155636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155636#issuecomment-1016504816
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have a test to make sure it runs, since it apparently _builds_ even with an incompatible Mercurial version _sigh_.

Then we can add the test to mercurial.passthru.tests and get better confidence when we update these things.
