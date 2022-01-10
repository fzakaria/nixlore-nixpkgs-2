From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: use fetchFromGitea
Date: Mon, 10 Jan 2022 21:09:50 +0000
Message-ID: <154182.rc781549825@nixpkgs.nixlore.dev>
In-Reply-To: <154182.rc780829156@nixpkgs.nixlore.dev>
References: <154182@nixpkgs.nixlore.dev> <154182.rc780829156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154182#discussion_r781549825
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wownero/default.nix b/pkgs/applications/blockchains/wownero/default.nix
> @@ -23,6 +15,12 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = false;
>    };
>  
> +  randomwow = fetchgit {

thanks I did not know this existed
