From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixiewps: 1.2.2 -> 1.4.2
Date: Tue, 26 Jul 2022 07:15:26 +0000
Message-ID: <182605.rc929606584@nixpkgs.nixlore.dev>
In-Reply-To: <182605.patch.0a36bda7fd51@nixpkgs.nixlore.dev>
References: <182605@nixpkgs.nixlore.dev> <182605.patch.0a36bda7fd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182605#discussion_r929606584
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
> @@ -2,18 +2,16 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pixiewps";
> -  version = "1.2.2";
> +  version = "1.4.2";
>    src = fetchFromGitHub {
> -    owner = "wiire";
> +    owner = "wiire-a";

The homepage should also be updated with the new username (with a small comment in the commit that the owner changed its username)
