From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Thu, 13 Jul 2023 19:04:29 +0000
Message-ID: <213453.c1634751096@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1634751096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added this to `pkgs.tests.cross.sanity`, but commented out since it is not fixed yet.

- https://github.com/NixOS/nixpkgs/pull/243321
