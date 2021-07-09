From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poco: propagate dependencies imported by CMake scripts
Date: Fri, 09 Jul 2021 18:11:29 +0000
Message-ID: <98186.c877367648@nixpkgs.nixlore.dev>
In-Reply-To: <98186@nixpkgs.nixlore.dev>
References: <98186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98186#issuecomment-877367648
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this from @lopsided98's fork for a few weeks and it's worked great for me— I'd love to get it merged.

Looks like the only changes needed to resolve the merge conflict are on the first line: `pkg-config` instead of `pkgconfig`, and including `lib` separately from `stdenv`.
