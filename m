From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 19:05:42 +0000
Message-ID: <143160.rc737764949@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737755014@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737755014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737764949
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

I’m not sure upstream considers this a bug, and the solution may be different. I'd rather keep the patch local for now. We may remove it if 1.6 fixes the issue.
