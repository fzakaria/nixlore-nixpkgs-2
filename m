From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Thu, 10 Jun 2021 13:00:28 +0000
Message-ID: <125701.rc649159253@nixpkgs.nixlore.dev>
In-Reply-To: <125701.patch.0a8c8049d9fc@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev> <125701.patch.0a8c8049d9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#discussion_r649159253
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -267,3 +267,14 @@ Other examples of reasons are:
>  - Previously the build would fail due to, e.g., `getaddrinfo` not being defined
>  - The previous download links were all broken
>  - Crash when starting on some X11 systems
> +
> +#### Acceptable backport criteria
> +
> +The stable branch does have some changes which cannot be backported. Most notable are breaking changes. The desire is to have stable users be uninterrupted when updating packages.

First sentence needs rewording I think.
