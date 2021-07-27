From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mergerfs: 2.32.4 -> 2.32.6
Date: Tue, 27 Jul 2021 08:56:27 +0000
Message-ID: <131636.rc677255626@nixpkgs.nixlore.dev>
In-Reply-To: <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev> <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636#discussion_r677255626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
> @@ -1,30 +1,36 @@
> [...]
> -    sha256 = "0izswg6bya13scvb37l3gkl7mvi8q7l11p4hp4phdlcwh9jvdzcj";
> +    rev = "3b6fe008517aeda715c306eaf4914f6f537da88d";
> +    sha256 = "sha256-TQGlvFBYoVO8Qa8rAfIbTgTIsW1I3MfYKT5uwkz175Y=";
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ python3 ];
> +  buildInputs = [ python3Packages.python ];

```suggestion
  buildInputs = [ python3 ];
```
