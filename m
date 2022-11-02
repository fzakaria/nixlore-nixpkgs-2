From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 1.1.1 -> 1.1.2
Date: Wed, 02 Nov 2022 18:26:19 +0000
Message-ID: <196801.c1301049849@nixpkgs.nixlore.dev>
In-Reply-To: <196801@nixpkgs.nixlore.dev>
References: <196801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196801#issuecomment-1301049849
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should we add time.timeZone = "UTC" to the test or should we ignore the errors until it is fixed upstream?

I would integrate that fix into the/a "nixos/tests/bazarr: fix it" commit, then do the version bump.
