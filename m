From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireproxy: init at 1.0.5
Date: Wed, 04 Jan 2023 09:00:29 +0000
Message-ID: <208894.rc1061261289@nixpkgs.nixlore.dev>
In-Reply-To: <208894.patch.fc50f868a00d@nixpkgs.nixlore.dev>
References: <208894@nixpkgs.nixlore.dev> <208894.patch.fc50f868a00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208894#discussion_r1061261289
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireproxy/default.nix b/pkgs/tools/networking/wireproxy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "wireproxy";
> +    rev = "v${version}";
> +    hash = "sha256-5xyKmFxXYhrR8EbG1/ByD10lhkPT9Ky1lq+LL2djaao=";
> +  };
> +
> +  ldflags = [
> +    "-X main.version=v${version}"
> +  ];

#177698
```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X main.version=v${version}"
  ];
```
