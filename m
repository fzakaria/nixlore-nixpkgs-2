From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: 0.9.1 -> 0.9.2
Date: Wed, 14 Apr 2021 19:10:35 +0000
Message-ID: <119447.rc613519704@nixpkgs.nixlore.dev>
In-Reply-To: <119447.patch.63bc9709d255@nixpkgs.nixlore.dev>
References: <119447@nixpkgs.nixlore.dev> <119447.patch.63bc9709d255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119447#discussion_r613519704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
> @@ -22,23 +22,15 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-i6Zg6bfHZ9NHwqCouX9m9YqD0VtiWW8DEkxS0hdUyIE=";
> +    sha256 = "sha256-Ylw02Mz9H4wIWfq59za/X7xfhgW9o0DNU55nLFqeUeo=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
