From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Thu, 28 Oct 2021 09:38:24 +0000
Message-ID: <143160.rc738217782@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737755014@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737755014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r738217782
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    sha256 = "71831122f7b43245d3289617064e0b561817c0130ee1773c1b957841b28b854c";
> +  };
> +  tlType = "run";
> +
> +  # There's only the Makefile
> +  dontConfigure = true;
> +
> +  # Reported upstream as MR!25

I removed the need for a patch by modifying the paths to use the same pattern as the "portable" version. This isn't too elegant, but works.
