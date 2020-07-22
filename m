From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Wed, 22 Jul 2020 17:02:16 +0000
Message-ID: <91974.c662571729@nixpkgs.nixlore.dev>
In-Reply-To: <91974@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#issuecomment-662571729
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this looks great to me; I had tried something similar at one point when adding those new files.

Do note when you fix conflicts that we now touch all the flags files so downstream can unconditionally cat them.
