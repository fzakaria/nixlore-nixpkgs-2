From: "pleshevskiy" <pleshevskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Tue, 25 Oct 2022 18:37:38 +0000
Message-ID: <196937.rc1004843798@nixpkgs.nixlore.dev>
In-Reply-To: <196937.rc1002201988@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.rc1002201988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1004843798
X-GitHub-Login: pleshevskiy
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

I've removed these parameters as you suggested
