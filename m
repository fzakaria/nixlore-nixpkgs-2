From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 16:25:28 +0000
Message-ID: <227420.rc1174435190@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1173973392@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1173973392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174435190
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/bin.nix b/pkgs/development/python-modules/openai-triton/bin.nix
> @@ -0,0 +1,70 @@
> [...]
> +    lit
> +    zlib
> +  ];
> +
> +  dontStrip = true;
> +
> +  postFixup = ''
> +    chmod +x "$out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas"

(resolved, cf the [comment above](https://github.com/NixOS/nixpkgs/pull/227420/files#diff-b9a9b49b542a64347e1bdae8903bdaf20dbd564141baac4c152c826ad770cbcbR45))
