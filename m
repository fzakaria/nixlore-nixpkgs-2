From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Mon, 03 May 2021 16:07:05 +0000
Message-ID: <121524.rc625193725@nixpkgs.nixlore.dev>
In-Reply-To: <121524.rc625170873@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev> <121524.rc625170873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#discussion_r625193725
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "earthly";
> +    repo = "earthly";
> +    rev = "v${version}";
> +    sha256 = "1d9p2f79f2k7nnka9qja3dlqvvl240l09frkb17ff2f5kyi1qabv";
> +  };
> +
> +  doCheck = false;

Yeah, you're right, no reason at all.
