From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 17:59:41 +0000
Message-ID: <218870.c1483883865@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483883865
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My imagination: _rename_ _all_ the attributes to «-obsolete» versions, add _aliases_ (forbidden to use from inside Nixpkgs; maybe we can add lib.warn _there_?), add release notes item about incompatible-but-better interface and migration period.

This is probably over-engineering, but I cannot convince myself of that fact without external help.
