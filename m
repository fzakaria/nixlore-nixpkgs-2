From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Mon, 18 Sep 2023 17:59:43 +0000
Message-ID: <253876.c1724107977@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1724107977
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding faketty: sudo lecture was disabled due to the pty issue, which is now solved. it could possibly be enabled in another pr.

That's gone, since I separated the testsuites, and I'll leave `sudo`'s testsuite to its maintainer.

> given how large this has become and the lack of other issues with this pr I'd go for a merge, we can do the rest after merge. Is this okay with everyone?

Fine by me.  However, if the size of the diff is an issue for others, you can also split the PR:
- 409d29ca737309e51e58483aa0ef0a8d4489d9a1..f0107b4f63a70925050954f647d14f6e256362d8 is purely refactorings for the `sudo` module
- 914bf5836974520e6cfd3e687dead3937f6d3db2..d63eb55e81ad6a87263c0c94f4362fd64d780e50 is the actual sudo-rs support.
