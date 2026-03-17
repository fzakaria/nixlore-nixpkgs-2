From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 17 Mar 2026 18:09:15 +0000
Message-ID: <216025.c4076992611@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4076992611
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to report that I was able to get this rebased and updated. It took some time to get the tests over in python-nixos-nspawn to work again - particularly the test for config activation. With that resolved, I was also able to take out a lot of the nspawn-specific code and exceptions that were previously present in the changes.

I am now running a bunch of the NixOS test suite, specifically the containers tests and activation tests, to ensure there are no regressions. I'm not expecting any issues, so I have marked this as ready for review.
