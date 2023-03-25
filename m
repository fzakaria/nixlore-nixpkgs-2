From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 17:45:21 +0000
Message-ID: <218870.c1483881049@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483881049
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm wait, you want to say that we can just add this with no renaming (but add a lot of deprecation comments, and a deprecation comment in release notes)? Hmmm. Tempting.

Yes it is possible, because the only new attribute is `sbclPackages`, otherwise the existing CL implementation attributes ( `sbcl`, ... ) are enhanced. (well there is the `wrapLisp` function, which conflicts with the current one, and is documented in the manual section. But we can rename the old one.)
