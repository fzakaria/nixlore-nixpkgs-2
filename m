From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 22:54:47 +0000
Message-ID: <114049.c784571613@nixpkgs.nixlore.dev>
In-Reply-To: <114049@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#issuecomment-784571613
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream repo contains [tests](https://github.com/pbalogh77/fiblary/tree/master/fiblary3/tests). If possible should those tests run during the build.

I did try this before, and it looks like the tests are excluded from the PyPI distribution (I'm guessing because the test package is excluded from setup.py).  Is this a common issue?  I could build from GitHub instead, but the repo doesn't have tags for any recent releases.

> If not, please add at least `pythonImportsCheck`. Thanks.

Done, thanks.
