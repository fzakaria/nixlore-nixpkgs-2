From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: 0.0.1 -> 0.0.2
Date: Mon, 18 Oct 2021 15:23:20 +0000
Message-ID: <142093.rc731045387@nixpkgs.nixlore.dev>
In-Reply-To: <142093.rc731035027@nixpkgs.nixlore.dev>
References: <142093@nixpkgs.nixlore.dev> <142093.rc731035027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142093#discussion_r731045387
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -1,36 +1,38 @@
> [...]
> -      repo = "swaycwd";
> -      rev = "aca81695ec2102b9bca6f5bae364f69a8b9d399f";
> -      hash = "sha256-MkyY3wWByQo0l0J28xKDfGtxfazVPRyZHCObl9Fszh4=";
> -    };
> +  src = fetchFromGitLab {
> +    owner = "cab404";
> +    repo = name;
> +    rev = version;

Sorry for that :sweat:
