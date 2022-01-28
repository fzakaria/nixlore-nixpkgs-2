From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: 10.8.0 -> 10.8.1
Date: Fri, 28 Jan 2022 10:12:15 +0000
Message-ID: <157000.c1024069395@nixpkgs.nixlore.dev>
In-Reply-To: <157000@nixpkgs.nixlore.dev>
References: <157000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157000#issuecomment-1024069395
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package tests run successful on x86_64-linux.

Someone would have to debug the darwin test failure. I don't have a test system for that. Maybe a package should have maintainers for all supported systems. But this package is generally not perfect, so we could merge the update now and if someone cares, they can have a look into the issue.
