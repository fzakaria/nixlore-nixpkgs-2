From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] linux: remove 5.18
Date: Tue, 15 Nov 2022 13:40:14 +0000
Message-ID: <191774.c1315325446@nixpkgs.nixlore.dev>
In-Reply-To: <191774@nixpkgs.nixlore.dev>
References: <191774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191774#issuecomment-1315325446
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about having some kind of attribute (like `insecure = true;`, similar to `broken = true;`) which, by default, throws an error if the user has such a package in the configuration (so that he doesn't end up using a known-vulnerable package, even as a dependency, without being notified about it), but that the user could easily override if he really wants to use the package? The error message could even include instructions to bypass the evaluation error.

we already have `knownVulnerabilities`
