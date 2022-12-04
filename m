From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump minver.nix to 2.8
Date: Sun, 04 Dec 2022 06:07:37 +0000
Message-ID: <203361.rc1038914322@nixpkgs.nixlore.dev>
In-Reply-To: <203361.r1203604876@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev> <203361.r1203604876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361#discussion_r1038914322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -472,18 +471,7 @@ rec {
>      ["&quot;" "&apos;" "&lt;" "&gt;" "&amp;"];
>  
>    # Obsolete - use replaceStrings instead.

Might as well convert it into a throw if the fallback is removed.
