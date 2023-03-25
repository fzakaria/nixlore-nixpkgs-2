From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 16:05:54 +0000
Message-ID: <218870.c1483858681@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483858681
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok (-:

Hmm, moving the current attributes will still break setups. I was thinking, maybe it's better to include a deprecation notice in the next release notes, plus a comment in code, without renaming? Later, remove the current attributes in the second next release, and only then add the new version (so park this pull request until two next releases).
