From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: add unit tests
Date: Fri, 05 Nov 2021 02:47:48 +0000
Message-ID: <144603.rc743356642@nixpkgs.nixlore.dev>
In-Reply-To: <144603.patch.c9ca52906639@nixpkgs.nixlore.dev>
References: <144603@nixpkgs.nixlore.dev> <144603.patch.c9ca52906639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144603#discussion_r743356642
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -45,6 +47,9 @@ stdenv.mkDerivation rec {
>      cmake
>      ninja
>      pkg-config
> +  ] ++ lib.optionals (!doInstallCheck) [

Shouldn't this be `(doInstallCheck)`?
