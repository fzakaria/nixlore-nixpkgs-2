From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Sun, 10 Sep 2023 23:18:11 +0000
Message-ID: <215116.rc1320883727@nixpkgs.nixlore.dev>
In-Reply-To: <215116.r1618950829@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev> <215116.r1618950829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1320883727
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "fvcore";
> +    rev = "6bde555";
> +    sha256 = "1vz9qif5iaxhwks5mhg9lrfr16aj5kb108dgphhcv0iq4nla2wsa";

Please use the new hash format: `hash = "sha256-something";`
