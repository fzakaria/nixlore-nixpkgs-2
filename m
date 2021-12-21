From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Tue, 21 Dec 2021 17:03:41 +0000
Message-ID: <151575.rc773304783@nixpkgs.nixlore.dev>
In-Reply-To: <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev> <151575.patch.31007093a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#discussion_r773304783
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tworld2/default.nix b/pkgs/games/tworld2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, SDL
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "tworld2";
> +  version = "2.2.0";
> +
> +  meta = with lib; {

This should really be at the end of the file
