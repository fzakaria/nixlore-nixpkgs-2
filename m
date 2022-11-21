From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 09:06:16 +0000
Message-ID: <202015.rc1027742026@nixpkgs.nixlore.dev>
In-Reply-To: <202015.r1187814855@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.r1187814855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027742026
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,5 +1,6 @@
>  { lib
> -, gcc11Stdenv
> +, stdenv
> +, clang_14

```suggestion
```
