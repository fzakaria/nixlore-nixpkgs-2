From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 25 Apr 2021 08:33:02 +0000
Message-ID: <119719.rc619775345@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619717137@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619717137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619775345
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/oniguruma.nix b/pkgs/servers/seafile-server/oniguruma.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "oniguruma";
> +  version = "unstable-2021-04-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "libevhtp";
> +    rev = "18c649203f009ef1d77d6f8301eba09af3777adf";

Great, I was a bit worried to see this unmaintained lib embedded :+1:
I will add your patches.
