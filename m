From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:35:40 +0000
Message-ID: <249721.rc1297233074@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297233074
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -67,99 +101,178 @@ writeTextFile {
>    executable = true;
>    destination = "/bin/my-file";
>  }
> +```
> +
> +Building on `writeTextFile`there are a series of simplifications which tailor it to a particular use case and are listed below.

```suggestion
Building on `writeTextFile`, there is a number of convenience functions which tailor it to a particular use case and are listed below.
```
