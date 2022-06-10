From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 10 Jun 2022 12:42:01 +0000
Message-ID: <175919.c1152318729@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1152318729
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just saw that we have 29 commits here. Can you please squash them to one per package, the maintainer addition and one for the service?

Yes, of course - wasn't sure it that would be squashed into one anyways.
But first got the order wrong, then saw your comment regarding preBuilt/postPatch ;)

healthchecks package uses the nixos test which uses the module, which uses the package. So should I split that in 3 commits, 2 commits, or leave it at one? With 2 commits the test declaration in the package would be broken, but that might not hurt as it's `passthru`?
