From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: add libxcrypt-legacy
Date: Thu, 30 Mar 2023 04:11:02 +0000
Message-ID: <223615.rc1152709395@nixpkgs.nixlore.dev>
In-Reply-To: <223615.rc1151574120@nixpkgs.nixlore.dev>
References: <223615@nixpkgs.nixlore.dev> <223615.rc1151574120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223615#discussion_r1152709395
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
> @@ -164,6 +165,7 @@ let
>        nativeBuildInputs = [
>          python3
>          stdenv.cc.cc
> +        libxcrypt-legacy

Fixed.
