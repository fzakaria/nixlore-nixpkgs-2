From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: malloc_trim memory after history is cleaned
Date: Tue, 06 Oct 2020 08:09:12 +0000
Message-ID: <99633.c704105723@nixpkgs.nixlore.dev>
In-Reply-To: <99633@nixpkgs.nixlore.dev>
References: <99633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99633#issuecomment-704105723
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h it has been applied on master now.

not sure how to use fetchpatch though, esp that the master version is slightly different than 3.1b - the patch needs some slight adjustments (to not be rejected), which has been done in this one

ofc we can also wait until a new stable version is released, then this patch is going to be irrelevant :)
