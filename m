From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.11 -> 2.2.13
Date: Sat, 30 Sep 2023 11:49:59 +0000
Message-ID: <254964.rc1341949895@nixpkgs.nixlore.dev>
In-Reply-To: <254964.patch.7e5d326ad391@nixpkgs.nixlore.dev>
References: <254964@nixpkgs.nixlore.dev> <254964.patch.7e5d326ad391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254964#discussion_r1341949895
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/cmake.patch b/pkgs/games/srb2/cmake.patch
> @@ -1,19 +1,61 @@
>  diff --git a/CMakeLists.txt b/CMakeLists.txt
> -index 915912af5..f5c2cf9cc 100644
> +index 80a3bdcd6..380a1573a 100644

It might be wise to see if a change that disables downloading is upstreamable.
