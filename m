From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 16 Jun 2022 17:21:37 +0000
Message-ID: <177272.rc899348308@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r899348308
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,50 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +### `config` Options Reference
> +
> +The following attributes can be passed in [`config`](#chap-packageconfig).
> +
> +```{=docbook}
> +<include xmlns="http://www.w3.org/2001/XInclude" href="../doc-support/result/config-options.docbook.xml"/>
> +```
> +

This duplicates the existing xinclude, causing the reported build failure.
Might have been caused by a bad rebase.
