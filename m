From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 2.3.0 -> 2.3.7
Date: Tue, 22 Aug 2023 22:31:41 +0000
Message-ID: <250779.rc1302255852@nixpkgs.nixlore.dev>
In-Reply-To: <250779.patch.ed86f377f207@nixpkgs.nixlore.dev>
References: <250779@nixpkgs.nixlore.dev> <250779.patch.ed86f377f207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250779#discussion_r1302255852
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -49,24 +49,24 @@ let
> [...]
> +    rev = "0c8fc90d2037588024d9964515c1e684f6007ecc";
> +    hash = "sha256-Ptzxad3ewmKJbbcmrBT+os4b4SR976zlCG9F0nq0x94=";
>    };
>    tinyobjloader = fetchFromGitHub {
>      owner = "tinyobjloader";
>      repo = "tinyobjloader";
>      rev = "1421a10d6ed9742f5b2c1766d22faa6cfbc56248";
> -    hash = "sha256-9z2Ne/WPCiXkQpT8Cun/pSGUwgClYH+kQ6Dx1JvW6w0=";

why this diff? if unnecessary, let's not change so as to keep the git blame clean
