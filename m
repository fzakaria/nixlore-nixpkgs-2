From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Sat, 21 Oct 2023 14:06:18 +0000
Message-ID: <260423.c1773801930@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1773801930
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

duckdb on release-23.05 is at version 0.7.1. every major change for duckdb is a breaking change for at least the on disk db format, and 0.8.0 and 0.9.0 also had breaking SQL changes.

this seems to invalidate the ability to backport as it violates the condition
>  Version updates which include new functionality (but no breaking changes)

as stated in the [manual](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches). Thus, I am not planning on putting together the backport.

Thanks everyone!
