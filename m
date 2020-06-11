From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: add
Date: Thu, 11 Jun 2020 03:52:34 +0000
Message-ID: <89206.rc438527848@nixpkgs.nixlore.dev>
In-Reply-To: <89206.rc438415104@nixpkgs.nixlore.dev>
References: <89206@nixpkgs.nixlore.dev> <89206.rc438415104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89206#discussion_r438527848
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_p11/default.nix b/pkgs/os-specific/linux/pam_p11/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenSC";
> +    repo = "pam_p11";
> +    rev = "pam_p11-${version}";
> +    sha256 = "1caidy18rq5zk82d51x8vwidmkhwmanf3qm25x1yrdlbhxv6m7lk";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];

Changed
