From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 14:00:44 +0000
Message-ID: <110930.rc565329882@nixpkgs.nixlore.dev>
In-Reply-To: <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev> <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#discussion_r565329882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  # The target installation directories are taken from `amazon-ec2-utils.spec`
> +  # of the source.
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +
> +    install -m755 ec2-metadata $out/bin/

```suggestion
    install -Dm755 ec2-metadata $out/bin/
```
