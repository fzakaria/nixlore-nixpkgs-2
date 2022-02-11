From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.4.8 -> 3.5.2
Date: Fri, 11 Feb 2022 21:19:52 +0000
Message-ID: <158191.rc805012074@nixpkgs.nixlore.dev>
In-Reply-To: <158191.r880688946@nixpkgs.nixlore.dev>
References: <158191@nixpkgs.nixlore.dev> <158191.r880688946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158191#discussion_r805012074
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
> @@ -9,24 +9,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "abseil-cpp";
> -  version = "20210324.2";
> +  version = "20211102.0";

No, this is 202103.nix and must remain at 20210324.
