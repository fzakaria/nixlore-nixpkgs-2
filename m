From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 15:49:50 +0000
Message-ID: <120534.rc619675491@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619672183@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619672183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619675491
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -83,6 +83,62 @@ If a security fix applies to both master and a stable release then, similar to r
>  
>  Critical security fixes may by-pass the staging branches and be delivered directly to release branches such as `master` and `release-*`.
>  
> +## Writing package tests {#submitting-changes-package-tests}

i think that is worse

there is not really a good place. all documentation should be restructured at some point (when markdown migration is finished)

it might be good to have it in the same chapter "Testing" with Nixos tests, but that is an a separate manual...

i just want to have the information there and it can be improved later
