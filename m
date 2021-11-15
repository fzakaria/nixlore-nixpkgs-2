From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Mon, 15 Nov 2021 00:02:19 +0000
Message-ID: <145714.rc748935687@nixpkgs.nixlore.dev>
In-Reply-To: <145714.patch.36f2aa12e672@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev> <145714.patch.36f2aa12e672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#discussion_r748935687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -136,6 +144,14 @@ let
>      '';
>  
>    remediate_insecure = attrs:
> +    let

One last little note: can we move this one or more levels up to dedupe it?

Other than that LGTM
