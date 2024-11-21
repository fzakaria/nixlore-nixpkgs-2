From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 23:37:51 +0000
Message-ID: <237540.rc1853085128@nixpkgs.nixlore.dev>
In-Reply-To: <237540.rc1853074052@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.rc1853074052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1853085128
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  fetchFromGitHub,
> +  openjdk,
> +  cctools,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +}:
> +let
> +  stdenv' = stdenv;

otherwise I get infinite recursion. I saw this patten  in another package, but I suppose in this case there is no reason to just use stdenv'
