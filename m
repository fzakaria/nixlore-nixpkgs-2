From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Wed, 02 Dec 2020 18:51:43 +0000
Message-ID: <105615.c737426208@nixpkgs.nixlore.dev>
In-Reply-To: <105615@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#issuecomment-737426208
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come across a few more warts:
 - the `nauty` hash changed (upstream modified the tarball with a bugfix)
 - the `pari 2.11.4` tarball moved
 - the `ppl` git repo at https://www.cs.unipr.it/git/gitweb.cgi?p=ppl/ppl.git;a=summary has become inaccessible.
