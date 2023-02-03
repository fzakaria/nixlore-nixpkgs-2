From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Fri, 03 Feb 2023 20:43:40 +0000
Message-ID: <213896.rc1096267516@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1095887281@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1095887281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1096267516
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.7.2";
>  
>    src = fetchFromGitHub {
>      repo = "agda-stdlib";
>      owner = "agda";
>      rev = "v${version}";
> -    sha256 = "0khl12jvknsvjsq3l5cbp2b5qlw983qbymi1dcgfz9z0b92si3r0";
> +    sha256 = "sha256-vvbyfC5+Yyx18IDikSbAAcTHHtU6krlz45Fd2YlwsBg=";

Thank you for this and your other review comments, very much appreciated. :-)
