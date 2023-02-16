From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 09:32:28 +0000
Message-ID: <216528.rc1108224875@nixpkgs.nixlore.dev>
In-Reply-To: <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1108224875
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    exec = "xemu";
> +    icon = "xemu";
> +  })] ;
> +
> +  preConfigure = let
> +    branch = "master";
> +    commit = "d8fa50e524c22f85ecb2e43108fd6a5501744351";
> +  in ''

Good versioning feature. I wonder if this should be moved somewhere to top...  by pname + version.
