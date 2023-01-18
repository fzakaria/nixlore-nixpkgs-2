From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.bintools-unwrapped: add missing symlinks
Date: Wed, 18 Jan 2023 02:01:33 +0000
Message-ID: <211161.c1386358378@nixpkgs.nixlore.dev>
In-Reply-To: <211161@nixpkgs.nixlore.dev>
References: <211161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211161#issuecomment-1386358378
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to do it this way mostly because I noticed we were already doing it, and I didn't feel like there was a good reason to change.  I didn't want to build with symlinks all the time, because I worried that could interfere with GNU stdenv builds, and I didn't want to add another `useLLVM` check to decide whether to enable it because that's on the way out.
