From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrepos: update to recent version
Date: Thu, 02 Feb 2023 14:12:16 +0000
Message-ID: <211097.c1413809054@nixpkgs.nixlore.dev>
In-Reply-To: <211097@nixpkgs.nixlore.dev>
References: <211097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211097#issuecomment-1413809054
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to add perl module perlPackages.LWP to runtime env of this derivation

You can accomplish that maybe with `propagatedBuildInputs`, the exact semantics of that are complicated sometimes.

If that doesn't work, try `makeWrapper`/`wrapProgram`.
