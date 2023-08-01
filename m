From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 18:22:42 +0000
Message-ID: <245322.rc1280994877@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273308473@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1280994877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -304,6 +304,11 @@ let
>      outputsToInstall = listOf str;
>      position = str;
>      available = unspecified;
> +    availability = unspecified;

> For now, maybe just move those lines into a section commented with "automatically generated in check-meta" or something

Implemented in 4a593cdd0542893b16934cc7553c1cde95b6a792
