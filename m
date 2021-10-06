From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2021-10-01 -> 2021-10-05
Date: Wed, 06 Oct 2021 21:52:33 +0000
Message-ID: <140795.c937211943@nixpkgs.nixlore.dev>
In-Reply-To: <140795@nixpkgs.nixlore.dev>
References: <140795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140795#issuecomment-937211943
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you doing all of this confusion just to avoid compilation warnings (the reason that initially moved to "compile Clang but not locally"), only because the upstream makefile does not have a better detection than "is the binary name named GCC or CLANG?"?

This is the job of upstream, not us, to take.
