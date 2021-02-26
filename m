From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtpms: 0.7.4 -> 0.8.0
Date: Fri, 26 Feb 2021 20:36:21 +0000
Message-ID: <114491.rc583903610@nixpkgs.nixlore.dev>
In-Reply-To: <114491.rc583865466@nixpkgs.nixlore.dev>
References: <114491@nixpkgs.nixlore.dev> <114491.rc583865466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114491#discussion_r583903610
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libtpms/default.nix b/pkgs/tools/security/libtpms/default.nix
> @@ -3,18 +3,18 @@
>  , fetchFromGitHub
>  , pkg-config, autoreconfHook
>  , openssl, perl
> -, tpm2Support ? false
> +, tpm2Support ? true

I guess we can.
