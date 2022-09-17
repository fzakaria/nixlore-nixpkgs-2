From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sat, 17 Sep 2022 21:43:28 +0000
Message-ID: <191560.rc973631502@nixpkgs.nixlore.dev>
In-Reply-To: <191560.patch.d1066e5ea2a3@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev> <191560.patch.d1066e5ea2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#discussion_r973631502
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "kluctl";
> +    rev = "v${version}";
> +    hash = "sha256-PHwGc5/lKF1ARQCsSb3BBmGsVNlD/3/yW71mfyJw2XM=";
> +  };
> +
> +  vendorHash = "sha256-Z1+HuqaF6KMBg0q/b3qX9gioR23dtSMp4eK9wSggpJY=";
> +
> +  ldflags = [ "-X main.version=v${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
```
