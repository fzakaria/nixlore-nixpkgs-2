From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 15:57:41 +0000
Message-ID: <120534.rc619676316@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619672183@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619672183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619676316
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -83,6 +83,62 @@ If a security fix applies to both master and a stable release then, similar to r
>  
>  Critical security fixes may by-pass the staging branches and be delivered directly to release branches such as `master` and `release-*`.
>  
> +## Writing package tests {#submitting-changes-package-tests}

The “Coding conventions” name is not the most fitting for Chapter 18 but looking at its contents, it is pretty clear stuff like this should go there – the whole chapter concerns itself with writing package expressions. On the other hand Chapter 19 (Submitting changes) mainly covers GitHub etiquette.
