From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtl: 7.0.2 -> 7.0.5
Date: Tue, 24 Jan 2023 16:34:13 +0000
Message-ID: <212100.rc1085587308@nixpkgs.nixlore.dev>
In-Reply-To: <212100.patch.250ec8d7486d@nixpkgs.nixlore.dev>
References: <212100@nixpkgs.nixlore.dev> <212100.patch.250ec8d7486d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212100#discussion_r1085587308
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtl/default.nix b/pkgs/development/libraries/xtl/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "0.7.5";
>  
>    src = fetchFromGitHub {
>      owner = "xtensor-stack";
>      repo = "xtl";
>      rev = version;
> -    sha256 = "177ym67sz544wdylksfkkpi6bqn34kagycfnb3cv0nkmpipqj9lg";
> +    sha256 = "sha256-huCmkWyasB9EV32waBB9IY86LsSjggp0b6Wz5Op+l4w=" ;

Hash mismatch.
