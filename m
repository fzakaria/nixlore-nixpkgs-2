From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage / prefetch-npm-deps doesn't support proxy
Date: Wed, 28 Jun 2023 12:52:25 +0000
Message-ID: <239190.c1611345034@nixpkgs.nixlore.dev>
In-Reply-To: <239190@nixpkgs.nixlore.dev>
References: <239190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239190#issuecomment-1611345034
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this report! It's a known problem, but we did not yet have an open issue for it, so this will be good for tracking

I was hoping we can swap out `ureq` for `isahc`, which uses libcurl and should automatically handle that, but last I touched my branch for that, it was having TLS cert validation issues

I'll hopefully get to this sometime in the next few weeks, unless someone else wants to work from my isahc branch and get it working before me (my work-in-progress commit is at https://github.com/lilyinstarlight/nixpkgs/commit/3b524a7f485c0071240b166f5d4f5f10da1f5b5c)
