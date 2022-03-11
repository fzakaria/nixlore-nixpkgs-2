From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Fri, 11 Mar 2022 17:07:43 +0000
Message-ID: <163583.rc824910370@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r824910370
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "funkin";
> +  version = "unstable-2021-04-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "ninjamuffin99";
> +    repo = "Funkin";
> +    rev = "faaf064e37d5a150d8aba451d740eeb81bd2e974";

update?
https://github.com/ninjamuffin99/Funkin/commits/master
