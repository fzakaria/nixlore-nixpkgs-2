From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sun, 29 May 2022 00:54:05 +0000
Message-ID: <174095.rc884194699@nixpkgs.nixlore.dev>
In-Reply-To: <174095.rc884190532@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.rc884190532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884194699
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  name = "pridefetch";
> +  src = fetchFromGitHub {
> +    owner = "SpyHoodle";
> +    repo = name;
> +    rev = "v" + version;
> +    inherit sha256;
> +  };
> +in stdenv.mkDerivation {

I don't think so, as pridefetch doesn't have stuff needed for a python package such as `setup.py`. It's an idea for the future, but it wouldn't be able to be used on the current version
