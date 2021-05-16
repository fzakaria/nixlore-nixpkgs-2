From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Sun, 16 May 2021 17:14:30 +0000
Message-ID: <121750.rc633114874@nixpkgs.nixlore.dev>
In-Reply-To: <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
References: <121750@nixpkgs.nixlore.dev> <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750#discussion_r633114874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -54,8 +55,6 @@ let
>          --ca-key ca/key.pem \
>          --ca-cert ca/cert.pem \
>          --domains selfsigned.local
> -
> -      chmod 600 ca/*

0077 equals 0600/0700 :heavy_check_mark:
