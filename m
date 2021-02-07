From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:11:13 +0000
Message-ID: <112302.rc571659801@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571659801
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfx/default.nix b/pkgs/development/libraries/openfx/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation {
>      sha256 = "0k9ggzr6bisn77mipjfvawg3mv4bz50b63v8f7w1jhldi1sfy548";
>    };
>  
> -  buildInputs = [ unzip ];
> +  nativeBuildInputs = [ unzip ];

fetchFromGitHub
