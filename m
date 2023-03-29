From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: add libxcrypt-legacy
Date: Wed, 29 Mar 2023 08:29:04 +0000
Message-ID: <223615.rc1151574120@nixpkgs.nixlore.dev>
In-Reply-To: <223615.patch.458306a75177@nixpkgs.nixlore.dev>
References: <223615@nixpkgs.nixlore.dev> <223615.patch.458306a75177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223615#discussion_r1151574120
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
> @@ -164,6 +165,7 @@ let
>        nativeBuildInputs = [
>          python3
>          stdenv.cc.cc
> +        libxcrypt-legacy

This should go to `buildInputs`.
