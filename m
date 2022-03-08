From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Tue, 08 Mar 2022 12:09:15 +0000
Message-ID: <156461.rc821601944@nixpkgs.nixlore.dev>
In-Reply-To: <156461.patch.021000482b9e@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev> <156461.patch.021000482b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#discussion_r821601944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libviperfx/default.nix b/pkgs/development/libraries/libviperfx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vipersaudio";
> +    repo = "viperfx_core_binary";
> +    rev = "6f7d0da725affe854f083baf5d90c70e172e4488";
> +    sha256 = "sha256-hfX46Kk91eQgiO3uhew91I6eEHxazhdGwSkhfNZ+HvQ=";
> +  };
> +
> +  dontBuild = true;

Can we build this from source? Downloading some .so from a GitHub Repo in Chinese is not so trust worthy.
