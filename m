From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Mon, 10 Aug 2020 01:47:01 +0000
Message-ID: <94828.rc467657719@nixpkgs.nixlore.dev>
In-Reply-To: <94828.rc467619677@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.rc467619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467657719
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "dopplerhq";
> +    repo = "cli";
> +    rev = version;
> +  };

Okie doke! Definitely an intriguing set of issues. I can also see how in nixpkgs it's probably best to follow standard conventions given maintainability concerns. I'll update this 👍🏼
