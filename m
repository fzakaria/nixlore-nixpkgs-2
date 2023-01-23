From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Mon, 23 Jan 2023 22:03:39 +0000
Message-ID: <211819.rc1084615851@nixpkgs.nixlore.dev>
In-Reply-To: <211819.rc1083260721@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev> <211819.rc1083260721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#discussion_r1084615851
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmate-sh/default.nix b/pkgs/tools/misc/rmate-sh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "rmate";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-fmK6h9bqZ0zO3HWfZvPdYuZ6i/0HZ1CA3FUnkS+E9ns=";
> +  };
> +
> +  buildPhase = ''
> +    true
> +  '';

Thanks! I tried `doBuild = false;`, as with `doCheck`, but it didn't work.
