From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Mon, 06 Feb 2023 19:35:43 +0000
Message-ID: <214011.rc1097835438@nixpkgs.nixlore.dev>
In-Reply-To: <214011.rc1096387958@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.rc1096387958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1097835438
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -4,8 +4,11 @@
>  , fetchpatch
>  , openssl
>  , libsamplerate
> +, python

I've changed it back to using `python3` and enable python support by default :+1:
