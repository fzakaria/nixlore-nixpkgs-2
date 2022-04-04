From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Mon, 04 Apr 2022 11:15:36 +0000
Message-ID: <166988.rc841624372@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc841481480@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc841481480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r841624372
X-GitHub-Login: thiagokokada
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

Fair enough.

I think this needs a comment tough. This is highly confusing.
