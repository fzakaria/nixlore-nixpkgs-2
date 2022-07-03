From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: declare private dependencies for static linking
Date: Sun, 03 Jul 2022 22:46:56 +0000
Message-ID: <180045.r1026902801@nixpkgs.nixlore.dev>
In-Reply-To: <180045@nixpkgs.nixlore.dev>
References: <180045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180045#pullrequestreview-1026902801
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Patch looks good to me.  I checked all the packages with cryptsetup as a build input to see if just this was enough to fix any of them in `pkgsStatic` on its own — unfortunately it isn't, but that's no reason not to fix it. :)
