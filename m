From: "BattleCh1cken" <BattleCh1cken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] arduino-language-server: init at 0.7.1
Date: Fri, 02 Sep 2022 19:48:21 +0000
Message-ID: <189368.rc961963701@nixpkgs.nixlore.dev>
In-Reply-To: <189368.rc961450330@nixpkgs.nixlore.dev>
References: <189368@nixpkgs.nixlore.dev> <189368.rc961450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189368#discussion_r961963701
X-GitHub-Login: BattleCh1cken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "arduino-language-server";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arduino";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-FnkXtjktj22LCkmFPxzQ72qiVBC1WR/ZiwMsmZPL578=";

Is this just because sha256 is already specified by the hash?
