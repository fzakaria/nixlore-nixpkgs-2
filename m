From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvm-ce: add graalvm17-ce
Date: Thu, 21 Oct 2021 19:22:04 +0000
Message-ID: <142388.c948930395@nixpkgs.nixlore.dev>
In-Reply-To: <142388@nixpkgs.nixlore.dev>
References: <142388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142388#issuecomment-948930395
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Fixed.

Also one last change: I added `hashes` parameter to `mkGraal` function to make it actually useful (someone can now pass a custom hashmap to it to build other versions of GraalVM).
