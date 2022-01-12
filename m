From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yubikey-manager: replace myself as maintainer with other known users
Date: Wed, 12 Jan 2022 11:14:14 +0000
Message-ID: <154705.rc782967186@nixpkgs.nixlore.dev>
In-Reply-To: <154705.patch.770e32fa8970@nixpkgs.nixlore.dev>
References: <154705@nixpkgs.nixlore.dev> <154705.patch.770e32fa8970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154705#discussion_r782967186
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
> @@ -61,6 +61,6 @@ python3Packages.buildPythonPackage rec {
>  
>      license = licenses.bsd2;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ benley mic92 ];
> +    maintainers = with maintainers; [ benley lassulus  pinpox  ];

```suggestion
    maintainers = with maintainers; [ benley lassulus pinpox ];
```
