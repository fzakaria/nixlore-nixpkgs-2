From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Mon, 12 Oct 2020 17:57:43 +0000
Message-ID: <91123.rc503449819@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc495176783@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc495176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r503449819
X-GitHub-Login: doronbehar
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

Nixpkgs' Java source build support is awful, some packages succeed in doing this, but it's never pretty.
