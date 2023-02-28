From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Tue, 28 Feb 2023 14:47:54 +0000
Message-ID: <218803.rc1120185240@nixpkgs.nixlore.dev>
In-Reply-To: <218803.rc1120166746@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.rc1120166746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1120185240
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,30 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, doCheck ? true
> +, withFeatures ? p: p

In case there will be a default set of features in the future, this can be used to override *and* extend this default set; if we have a list we can only replace *xor* append.
