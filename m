From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boops: init at 1.4.0
Date: Sat, 22 May 2021 20:20:40 +0000
Message-ID: <123940.rc637446792@nixpkgs.nixlore.dev>
In-Reply-To: <123940.rc637412938@nixpkgs.nixlore.dev>
References: <123940@nixpkgs.nixlore.dev> <123940.rc637412938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123940#discussion_r637446792
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "BOops";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sjaehn";
> +    repo = pname;

Most of the other plugins in this series have the same capitalization:
https://github.com/NixOS/nixpkgs/blob/7ecb53ac5b2fa50eedb2f56310ce1a83ee6aa19e/pkgs/applications/audio/bslizr/default.nix#L4
https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/audio/bsequencer/default.nix#L4
https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/audio/bshapr/default.nix#L4
https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/audio/bjumblr/default.nix#L4
