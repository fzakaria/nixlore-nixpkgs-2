From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Sat, 03 Apr 2021 08:10:06 +0000
Message-ID: <116475.rc606635657@nixpkgs.nixlore.dev>
In-Reply-To: <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r606635657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,50 @@ If a security fix applies to both master and a stable release then, similar to r
>  
>  Critical security fixes may by-pass the staging branches and be delivered directly to release branches such as `master` and `release-*`.
>  
> +## Deprecating/removing packages {#submitting-changes-deprecating-packages}
> +
> +When software projects got discontinued, are unmaintained for a year, broken for a year or have severe security vulnerabilities that don't get fixed, we should remove them. Another reason would be that there is no maintainer for the package in nixpkgs for more than 6 months. In any case, it should always be attempted to find a new maintainer or fix smaller issues first.

> When software projects got discontinued, are unmaintained for a year, broken for a year or have severe security vulnerabilities that don't get fixed, we should remove them. Another reason would be that there is no maintainer for the package in nixpkgs for more than 6 months.

This is quite a step and controversial. Probably better to leave the "when to remove" and stick with "how to remove" in this PR.
