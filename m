From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 07 Jun 2020 22:39:28 +0000
Message-ID: <89775.c640290484@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-640290484
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't shake the feeling that we may need a better solution than this. Possibly an intermediate derivation to parse a given Android package XML and output JSON?

Effectively, I'd like to be able to point androidenv at a custom repo definition and have it just work. Just using the XML is more direct than having to create a .nix.

I'll give it some thought but am welcome to suggestions. Android development requires lots of different tool versions as Google releases them and I don't like either solution of needing to wait on androidenv to update or maintaining my own fork of it for Android projects.
