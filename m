From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python36: 3.6.12 -> 3.6.13; python37: 3.7.9 -> 3.7.10; python27/38/39/310: fix CVE-2021-3177
Date: Fri, 19 Feb 2021 01:04:47 +0000
Message-ID: <113659.c781741608@nixpkgs.nixlore.dev>
In-Reply-To: <113659@nixpkgs.nixlore.dev>
References: <113659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113659#issuecomment-781741608
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we want to do about python27? I know it's dead and EOL and we should maybe start an organized effort to try and get rid of it, where it's not needed, but before that, do we want to patch this?

Upstream does not seem to provide patches anymore(?), but various other distros seem to be backporting fixes like this one, e.g. gentoo has a patch for it here: https://gitweb.gentoo.org/fork/cpython.git/commit/?h=gentoo-2.7-vanilla&id=fab838b2ee7cfb9037c24f0f18dfe01aa379b3f7
