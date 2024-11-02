From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-codeartifact-proxy: init at 0.5.1
Date: Sat, 02 Nov 2024 00:46:01 +0000
Message-ID: <228654.rc1826429110@nixpkgs.nixlore.dev>
In-Reply-To: <228654.rc1821038499@nixpkgs.nixlore.dev>
References: <228654@nixpkgs.nixlore.dev> <228654.rc1821038499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228654#discussion_r1826429110
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aws-codeartifact-proxy/default.nix b/pkgs/servers/aws-codeartifact-proxy/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sktan";
> +    repo = "aws-codeartifact-proxy";
> +    rev = "v${version}";
> +    hash = "sha256-mHXqwH6C6jUighkeRUu4H30z0o+Y0Zh7aE6foGZ2gKY=";
> +  } + "/src";

Thanks, I hadn't been aware of this attribute before. Implemented in 19017c3b1019dccd9de255e06d74917df699bc2d.
