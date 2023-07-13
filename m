From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Thu, 13 Jul 2023 10:49:39 +0000
Message-ID: <213453.c1634017574@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1634017574
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I *think* this is fixed, and more cleanly,~ by https://github.com/NixOS/nixpkgs/pull/243230  Edit: it is not.  :frowning_face: I will keep trying.

Test is in https://github.com/NixOS/nixpkgs/pull/243248

Currently building.
