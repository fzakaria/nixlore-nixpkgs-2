From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Thu, 05 Oct 2023 16:48:30 +0000
Message-ID: <249553.rc1347717179@nixpkgs.nixlore.dev>
In-Reply-To: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1347717179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    requests
> +    tqdm
> +  ];
> +
> +  patches = [ ./disable-copy.patch ];

```suggestion
  # It'd be nice if upstream was aware of this discomfort..  
  patches = [ ./disable-copy.patch ];
```
