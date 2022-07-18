From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix crashes by disabling pcre2 jit
Date: Mon, 18 Jul 2022 09:54:20 +0000
Message-ID: <181908.c1186997805@nixpkgs.nixlore.dev>
In-Reply-To: <181908@nixpkgs.nixlore.dev>
References: <181908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181908#issuecomment-1186997805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since #179444 we now have pcre2 jit enabled.

jit was enabled before that just not for m1 macs.

The linked PR added ``--enable-jit-sealloc`` which makes jit work if memory is not executable.
