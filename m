From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: malloc_trim memory after history is cleaned
Date: Fri, 27 Nov 2020 01:21:22 +0000
Message-ID: <99633.c734525454@nixpkgs.nixlore.dev>
In-Reply-To: <99633@nixpkgs.nixlore.dev>
References: <99633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99633#issuecomment-734525454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure how to use fetchpatch though

it normalizes the patch compared to fetchurl to better apply.

> esp that the master version is slightly different than 3.1b - the patch needs some slight adjustments (to not be rejected), which has been done in this one
> 
> ofc we can also wait until a new stable version is released, then this patch is going to be irrelevant :)

breaking tmux with bugs will hit a lot of people. Just being careful when fetching pre release patches.
