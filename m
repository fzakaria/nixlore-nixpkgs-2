From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Mon, 24 Apr 2023 18:18:16 +0000
Message-ID: <216361.c1520625506@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1520625506
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most people are running into this "just" because they're using a (sufficiently) different commit for their NixOS and their steam.  (or forgot to pull 32-bit drivers into OS, but I think that causes different message)

A "proper" fix, i.e. making even mismatching version work seems even getting further away.  Upstream mesa is going towards more strict version matching than before.
