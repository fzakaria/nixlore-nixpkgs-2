From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis: 2021-02-28 -> 2021-04-20
Date: Wed, 21 Apr 2021 16:13:24 +0000
Message-ID: <120077.rc617692472@nixpkgs.nixlore.dev>
In-Reply-To: <120077.patch.d3059bfff3f4@nixpkgs.nixlore.dev>
References: <120077@nixpkgs.nixlore.dev> <120077.patch.d3059bfff3f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120077#discussion_r617692472
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis/default.nix b/pkgs/data/themes/orchis/default.nix
> @@ -1,20 +1,27 @@
> [...]
> -    sha256 = "sha256-HmC2e34n1eThFGgw9OzSgp5VFJOylyozpXgk9SO84+I=";
> +    sha256 = "sha256-cCUmainVTqFztZGpL2z2Zj6zcE2SQBWrec6yNFUMo5M=";
>    };
>  
>    nativeBuildInputs = [ gtk3 ];
>  
> -  buildInputs = [ gnome-themes-extra ];
> +  buildInputs = [ gnome-themes-extra sassc ];

`sassc` is a build-time dependency.
```nix
  nativeBuildInputs = [ sassc ];
  buildInputs = [ gnome-themes-extra ];
```
