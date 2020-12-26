From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix cross-compilation
Date: Sat, 26 Dec 2020 11:47:05 +0000
Message-ID: <107606.rc548974749@nixpkgs.nixlore.dev>
In-Reply-To: <107606.patch.c0681ac66a4f@nixpkgs.nixlore.dev>
References: <107606@nixpkgs.nixlore.dev> <107606.patch.c0681ac66a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107606#discussion_r548974749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -1,4 +1,5 @@
>  { stdenv
> +, pkgs

I thought you should never put pkgs into inputs?
