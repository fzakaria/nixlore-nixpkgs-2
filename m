From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jiwer: init at 3.0.1
Date: Mon, 03 Apr 2023 11:24:15 +0000
Message-ID: <224464.rc1155830785@nixpkgs.nixlore.dev>
In-Reply-To: <224464.patch.8fd99e121283@nixpkgs.nixlore.dev>
References: <224464@nixpkgs.nixlore.dev> <224464.patch.8fd99e121283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224464#discussion_r1155830785
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jiwer/default.nix b/pkgs/development/python-modules/jiwer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jitsi";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-bH5TE6mcSG+WqvjW8Sd/o5bCBJmv9zurFEG2cVY/vYQ=";
> +  };
> +
> +  format = "pyproject";

Ideally, this should be right under `version`.
