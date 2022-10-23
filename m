From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Sun, 23 Oct 2022 18:41:41 +0000
Message-ID: <196937.rc1002751732@nixpkgs.nixlore.dev>
In-Reply-To: <196937.rc1002201988@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.rc1002201988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1002751732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, rustPlatform
> +, llvmPackages
> +, clang
> +, fetchFromGitHub
> +, withJemallocAllocator ? true
> +, withChineseTokenizer ? true
> +, ...

Yes, I know but why do we want them. Wouldn't it be even better if we enabled those features all the time?
