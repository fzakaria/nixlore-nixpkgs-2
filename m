From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Mon, 04 Apr 2022 16:32:05 +0000
Message-ID: <166988.rc841934764@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc841481480@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc841481480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r841934764
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/argononed/default.nix b/pkgs/misc/drivers/argononed/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "argononed";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitLab {
> +    owner = "DarkElvenAngel";
> +    repo = pname;
> +    rev = "d50040115beece36a0259cef2248eff467286207";

Sadly, it seems they don't have tarballs (or tagged versions at all). I think their intended installation method is through their repository scripts (instead of downstream packaging)
