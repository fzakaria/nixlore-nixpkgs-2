From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Fri, 25 Sep 2020 19:00:05 +0000
Message-ID: <91123.rc495176783@nixpkgs.nixlore.dev>
In-Reply-To: <91123.patch.52a7a2df1545@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.patch.52a7a2df1545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r495176783
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "unciv";
> +
> +  version = "3.9.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";

Would be nice to build this from source (if doable with reasonable effort)
