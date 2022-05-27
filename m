From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Fri, 27 May 2022 15:32:03 +0000
Message-ID: <174956.rc883725160@nixpkgs.nixlore.dev>
In-Reply-To: <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r883725160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "new-lg4ff";
> +    rev = "f2aa8e7ce0163015d65940189e441cbc40d41df5";
> +    sha256 = "y+Kgwx/luqFI5kcP+OSVJUxPSO7tK70NXdbK5UeuqWs=";
> +  };
> +
> +  hardeningDisable = [ "format" "pic" ];
> +
> +  preBuild = ''

Can we do this already in postPatch?
