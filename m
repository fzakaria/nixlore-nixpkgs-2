From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Fri, 03 Feb 2023 23:48:39 +0000
Message-ID: <214011.rc1096387958@nixpkgs.nixlore.dev>
In-Reply-To: <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1096387958
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -4,8 +4,11 @@
>  , fetchpatch
>  , openssl
>  , libsamplerate
> +, python

The plain `pjsip` library won't build now because this is a mandatory argument.
