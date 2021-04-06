From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Tue, 06 Apr 2021 22:14:44 +0000
Message-ID: <118588.c814471065@nixpkgs.nixlore.dev>
In-Reply-To: <118588@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#issuecomment-814471065
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When pandas is fixed on staging we can test this with home-assistant to see if it breaks tests.

That is not really necessary. Only two packages depend on `pytest-randomly` directly: `httplib2` and `fonttools`. There are a lot of rebuilds, but almost all of them are indirectly affected. I've confirmed that the test suites for the packages in question are unaffected.
