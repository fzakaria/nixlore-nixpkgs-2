From: "philg-dev" <philg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Thu, 10 Apr 2025 10:16:58 +0000
Message-ID: <226339.c2792262067@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-2792262067
X-GitHub-Login: philg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boustanihani well, what do you expect by using a pcloud version that is from before the fix for this issue got merged?

Both the pcloud version bump from 1.14.8 to 1.14.9 and the patchelf fix got merged on January 25th, so if you're on 1.14.8 you simply don't have the patchelf fix yet either.
